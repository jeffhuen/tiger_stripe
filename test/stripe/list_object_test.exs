defmodule Stripe.ListObjectTest do
  use ExUnit.Case, async: true

  alias Stripe.Events.V2CoreAccountCreatedEvent
  alias Stripe.{ListObject, SearchResult}
  alias Stripe.Services.{ProductService, SubscriptionService}
  alias Stripe.V2

  # Answers each request with the next response and reports its query params to the test.
  defp stub_responses(responses) do
    test = self()
    {:ok, agent} = Agent.start_link(fn -> responses end)

    Stripe.Test.stub(fn %{url: url} ->
      send(test, {:query, URI.decode_query(URI.parse(url).query || "")})
      Agent.get_and_update(agent, fn [next | rest] -> {next, rest} end)
    end)

    Stripe.Test.client("sk_test_123", max_retries: 0)
  end

  defp list_page(ids, has_more) do
    json(%{
      object: "list",
      url: "/v1/products",
      has_more: has_more,
      data: Enum.map(ids, &%{object: "product", id: &1})
    })
  end

  defp search_page(ids, next_page) do
    json(%{
      object: "search_result",
      url: "/v1/products/search",
      has_more: next_page != nil,
      next_page: next_page,
      data: Enum.map(ids, &%{object: "product", id: &1})
    })
  end

  defp json(body), do: {200, [], JSON.encode!(body)}

  defp unauthorized, do: {401, [], ~s({"error": {"message": "Expired API Key"}})}

  # Collects items as they arrive, so the test sees what was delivered before a raise.
  defp collect_until_raise(stream) do
    test = self()

    error =
      assert_raise Stripe.Error, fn ->
        Enum.each(stream, &send(test, {:item, &1.id}))
      end

    {received_items(), error}
  end

  defp received_items do
    receive do
      {:item, id} -> [id | received_items()]
    after
      0 -> []
    end
  end

  # -- V1 ListObject auto-paging -----------------------------------------------

  describe "ListObject.auto_paging_stream/3" do
    test "single page (has_more: false) yields items and stops" do
      Stripe.Test.stub(fn _req ->
        flunk("should not fetch another page")
      end)

      page = %ListObject{
        object: "list",
        data: [
          %Stripe.Resources.Charge{id: "ch_1", amount: 100},
          %Stripe.Resources.Charge{id: "ch_2", amount: 200}
        ],
        has_more: false,
        url: "/v1/charges"
      }

      client = Stripe.Test.client("sk_test_123")
      items = page |> ListObject.auto_paging_stream(client) |> Enum.to_list()

      assert [_, _] = items
      assert %Stripe.Resources.Charge{id: "ch_1"} = hd(items)
    end

    test "multi-page iteration uses starting_after cursor" do
      # Track calls to verify pagination params
      Process.put(:page_call, 0)

      Stripe.Test.stub(fn %{url: url} ->
        call = Process.get(:page_call)
        Process.put(:page_call, call + 1)

        assert url =~ "starting_after=ch_2"

        {200, [],
         JSON.encode!(%{
           "object" => "list",
           "data" => [
             %{"object" => "charge", "id" => "ch_3", "amount" => 300}
           ],
           "has_more" => false,
           "url" => "/v1/charges"
         })}
      end)

      page = %ListObject{
        object: "list",
        data: [
          %Stripe.Resources.Charge{id: "ch_1", amount: 100},
          %Stripe.Resources.Charge{id: "ch_2", amount: 200}
        ],
        has_more: true,
        url: "/v1/charges"
      }

      client = Stripe.Test.client("sk_test_123")
      items = page |> ListObject.auto_paging_stream(client) |> Enum.to_list()

      assert [_, _, _] = items
      assert Enum.map(items, & &1.id) == ["ch_1", "ch_2", "ch_3"]
      assert Process.get(:page_call) == 1
    end

    test "three pages iteration" do
      Process.put(:page_call, 0)

      Stripe.Test.stub(fn %{url: url} ->
        call = Process.get(:page_call)
        Process.put(:page_call, call + 1)

        case call do
          0 ->
            assert url =~ "starting_after=ch_2"

            {200, [],
             JSON.encode!(%{
               "object" => "list",
               "data" => [%{"object" => "charge", "id" => "ch_3"}],
               "has_more" => true,
               "url" => "/v1/charges"
             })}

          1 ->
            assert url =~ "starting_after=ch_3"

            {200, [],
             JSON.encode!(%{
               "object" => "list",
               "data" => [%{"object" => "charge", "id" => "ch_4"}],
               "has_more" => false,
               "url" => "/v1/charges"
             })}
        end
      end)

      page = %ListObject{
        object: "list",
        data: [
          %Stripe.Resources.Charge{id: "ch_1"},
          %Stripe.Resources.Charge{id: "ch_2"}
        ],
        has_more: true,
        url: "/v1/charges"
      }

      client = Stripe.Test.client("sk_test_123")
      items = page |> ListObject.auto_paging_stream(client) |> Enum.to_list()

      assert Enum.map(items, & &1.id) == ["ch_1", "ch_2", "ch_3", "ch_4"]
      assert Process.get(:page_call) == 2
    end

    test "later pages keep the original params and only move the cursor" do
      client =
        stub_responses([
          list_page(["p1"], true),
          list_page(["p2"], true),
          list_page(["p3"], false)
        ])

      {:ok, page} =
        ProductService.list(client, %{active: true, limit: 1}, expand: ["data.default_price"])

      items = page |> ListObject.auto_paging_stream(client) |> Enum.map(& &1.id)

      first = %{"active" => "true", "limit" => "1", "expand[0]" => "data.default_price"}
      second = Map.put(first, "starting_after", "p1")
      third = Map.put(first, "starting_after", "p2")

      assert items == ["p1", "p2", "p3"]
      assert_received {:query, ^first}
      assert_received {:query, ^second}
      assert_received {:query, ^third}
    end

    test "merges params from opts over the original ones, whatever their key type" do
      client = stub_responses([list_page(["p1"], true), list_page(["p2"], false)])
      {:ok, page} = ProductService.list(client, %{active: true, limit: 1})

      page
      |> ListObject.auto_paging_stream(client, params: %{"limit" => 100, "type" => "good"})
      |> Stream.run()

      assert_received {:query, %{"limit" => "1"}}
      assert_received {:query, second}

      assert second == %{
               "active" => "true",
               "limit" => "100",
               "type" => "good",
               "starting_after" => "p1"
             }
    end

    test "walks backwards when the list was requested with ending_before" do
      client = stub_responses([list_page(["p4", "p5"], true), list_page(["p2", "p3"], false)])
      {:ok, page} = ProductService.list(client, %{ending_before: "p6", limit: 2})

      items = page |> ListObject.auto_paging_stream(client) |> Enum.map(& &1.id)

      assert items == ["p5", "p4", "p3", "p2"]
      assert_received {:query, %{"ending_before" => "p6"}}
      assert_received {:query, second}
      assert second == %{"ending_before" => "p4", "limit" => "2"}
    end

    test "pages through a nested list and keeps the filter in its url" do
      items = fn url, id, has_more ->
        %{
          object: "list",
          url: url,
          has_more: has_more,
          data: [%{object: "subscription_item", id: id}]
        }
      end

      url = "/v1/subscription_items?subscription=sub_1"

      client =
        stub_responses([
          json(%{object: "subscription", id: "sub_1", items: items.(url, "si_1", true)}),
          json(items.("/v1/subscription_items", "si_2", true)),
          json(items.("/v1/subscription_items", "si_3", false))
        ])

      {:ok, subscription} = SubscriptionService.retrieve(client, "sub_1")
      ids = subscription.items |> ListObject.auto_paging_stream(client) |> Enum.map(& &1.id)

      assert ids == ["si_1", "si_2", "si_3"]
      assert_received {:query, first} when first == %{}
      assert_received {:query, second}
      assert second == %{"subscription" => "sub_1", "starting_after" => "si_1"}
      assert_received {:query, third}
      assert third == %{"subscription" => "sub_1", "starting_after" => "si_2"}
    end

    test "raises the API error of a later page after yielding the items before it" do
      client = stub_responses([list_page(["p1"], true), unauthorized()])
      {:ok, page} = ProductService.list(client)

      {items, error} = page |> ListObject.auto_paging_stream(client) |> collect_until_raise()

      assert items == ["p1"]
      assert %{type: :authentication_error, http_status: 401} = error
    end

    test "raises when a later page is not a list" do
      client = stub_responses([list_page(["p1"], true), {200, [], "<html></html>"}])
      {:ok, page} = ProductService.list(client)

      {items, error} = page |> ListObject.auto_paging_stream(client) |> collect_until_raise()

      assert items == ["p1"]
      assert error.type == :api_error
    end

    test "later pages repeat the request options, and opts override them" do
      page_opts = [stripe_account: "acct_1", stripe_context: "ctx_1", api_version: nil]

      for {stream_opts, account} <- [{[], "acct_1"}, {[stripe_account: "acct_2"], "acct_2"}] do
        test = self()

        Stripe.Test.stub(fn %{url: url, headers: headers} ->
          send(test, {:headers, Map.new(headers)})
          list_page(["p1"], not (url =~ "starting_after"))
        end)

        client = Stripe.Test.client("sk_test_123")
        {:ok, page} = ProductService.list(client, %{}, [idempotency_key: "once"] ++ page_opts)
        page |> ListObject.auto_paging_stream(client, stream_opts) |> Stream.run()

        assert_received {:headers, %{"stripe-account" => "acct_1"}}
        assert_received {:headers, second}
        assert %{"stripe-account" => ^account, "stripe-context" => "ctx_1"} = second
        refute Map.has_key?(second, "stripe-version")
        refute Map.has_key?(second, "idempotency-key")
      end
    end

    test "inspect does not show an API key passed with the request" do
      client = stub_responses([list_page(["p1"], false)])
      {:ok, page} = ProductService.list(client, %{}, api_key: "sk_test_other")

      refute inspect(page) =~ "sk_test_other"
    end

    test "raises when has_more is true but there is no id or url to continue from" do
      for {url, data} <- [
            {"/v1/products", []},
            {"/v1/products", [%{object: "product"}]},
            {nil, [%{object: "product", id: "p1"}]}
          ] do
        client = stub_responses([json(%{object: "list", url: url, has_more: true, data: data})])
        {:ok, page} = ProductService.list(client)

        assert_raise Stripe.Error, ~r/has_more/, fn ->
          page |> ListObject.auto_paging_stream(client) |> Stream.run()
        end
      end
    end

    test "raises when a page does not say whether more items follow" do
      page = fn has_more ->
        json(%{
          object: "list",
          url: "/v1/products",
          data: [%{object: "product", id: "p2"}],
          has_more: has_more
        })
      end

      for later_page <- [page.(nil), page.("true")] do
        client = stub_responses([list_page(["p1"], true), later_page])
        {:ok, page} = ProductService.list(client)

        {items, error} = page |> ListObject.auto_paging_stream(client) |> collect_until_raise()

        assert items == ["p1", "p2"]
        assert error.message =~ "has_more"
      end
    end

    test "raises instead of requesting the same page again" do
      # The first request can already have the cursor: under an atom key, as a number, or
      # in another place among the params than on the next request.
      for {params, items} <- [
            {%{}, ["1", "1"]},
            {%{starting_after: "1"}, ["1"]},
            {%{ending_before: "1"}, ["1"]},
            {%{starting_after: 1}, ["1"]},
            {%{:starting_after => "1", "limit" => 1}, ["1"]},
            {%{:ending_before => "1", "active" => true}, ["1"]}
          ] do
        client = stub_responses(List.duplicate(list_page(["1"], true), 3))
        {:ok, page} = ProductService.list(client, params)

        assert {^items, _error} =
                 page |> ListObject.auto_paging_stream(client) |> collect_until_raise()
      end
    end

    test "does not fetch a page before the stream reaches it" do
      client = stub_responses([list_page(["p1", "p2"], true), unauthorized()])
      {:ok, page} = ProductService.list(client)

      assert [_, _] = page |> ListObject.auto_paging_stream(client) |> Enum.take(2)
    end

    test "laziness — Enum.take does not exhaust infinite pages" do
      Process.put(:page_call, 0)

      Stripe.Test.stub(fn _req ->
        Process.put(:page_call, Process.get(:page_call) + 1)

        {200, [],
         JSON.encode!(%{
           "object" => "list",
           "data" => [%{"object" => "charge", "id" => "ch_next"}],
           "has_more" => true,
           "url" => "/v1/charges"
         })}
      end)

      page = %ListObject{
        object: "list",
        data: [
          %Stripe.Resources.Charge{id: "ch_1"},
          %Stripe.Resources.Charge{id: "ch_2"},
          %Stripe.Resources.Charge{id: "ch_3"}
        ],
        has_more: true,
        url: "/v1/charges"
      }

      client = Stripe.Test.client("sk_test_123")
      # Take only 4 items from an infinite stream — should not fetch all pages
      items = page |> ListObject.auto_paging_stream(client) |> Enum.take(4)

      assert [_, _, _, _] = items
      assert Process.get(:page_call) == 1
    end
  end

  # -- V1 SearchResult auto-paging --------------------------------------------

  describe "SearchResult.auto_paging_stream/3" do
    test "single page (has_more: false) yields items and stops" do
      Stripe.Test.stub(fn _req ->
        flunk("should not fetch another page")
      end)

      page = %SearchResult{
        object: "search_result",
        data: [%Stripe.Resources.Charge{id: "ch_1"}],
        has_more: false,
        url: "/v1/charges/search",
        next_page: nil,
        total_count: 1
      }

      client = Stripe.Test.client("sk_test_123")
      items = page |> SearchResult.auto_paging_stream(client) |> Enum.to_list()

      assert [_] = items
    end

    test "multi-page iteration uses page token" do
      Process.put(:page_call, 0)

      Stripe.Test.stub(fn %{url: url} ->
        call = Process.get(:page_call)
        Process.put(:page_call, call + 1)

        case call do
          0 ->
            assert url =~ "page=token_abc"

            {200, [],
             JSON.encode!(%{
               "object" => "search_result",
               "data" => [%{"object" => "charge", "id" => "ch_3"}],
               "has_more" => true,
               "url" => "/v1/charges/search",
               "next_page" => "token_def",
               "total_count" => 5
             })}

          1 ->
            assert url =~ "page=token_def"

            {200, [],
             JSON.encode!(%{
               "object" => "search_result",
               "data" => [%{"object" => "charge", "id" => "ch_4"}],
               "has_more" => false,
               "url" => "/v1/charges/search",
               "next_page" => nil,
               "total_count" => 5
             })}
        end
      end)

      page = %SearchResult{
        object: "search_result",
        data: [
          %Stripe.Resources.Charge{id: "ch_1"},
          %Stripe.Resources.Charge{id: "ch_2"}
        ],
        has_more: true,
        url: "/v1/charges/search",
        next_page: "token_abc",
        total_count: 5
      }

      client = Stripe.Test.client("sk_test_123")
      items = page |> SearchResult.auto_paging_stream(client) |> Enum.to_list()

      assert Enum.map(items, & &1.id) == ["ch_1", "ch_2", "ch_3", "ch_4"]
      assert Process.get(:page_call) == 2
    end

    test "later pages keep the query and other params" do
      client = stub_responses([search_page(["p1"], "tok"), search_page(["p2"], nil)])
      {:ok, page} = ProductService.search(client, %{query: "active:'true'", limit: 1})

      items = page |> SearchResult.auto_paging_stream(client) |> Enum.map(& &1.id)

      assert items == ["p1", "p2"]
      assert_received {:query, %{"query" => "active:'true'"}}
      assert_received {:query, second}
      assert second == %{"query" => "active:'true'", "limit" => "1", "page" => "tok"}
    end

    test "raises the API error of a later page after yielding the items before it" do
      client = stub_responses([search_page(["p1"], "tok"), unauthorized()])
      {:ok, page} = ProductService.search(client, %{query: "active:'true'"})

      {items, error} = page |> SearchResult.auto_paging_stream(client) |> collect_until_raise()

      assert items == ["p1"]
      assert error.type == :authentication_error
    end

    test "raises on a page without has_more, or with the token that was just sent" do
      bad_pages = [
        json(%{
          object: "search_result",
          url: "/v1/products/search",
          data: [%{object: "product", id: "p2"}]
        }),
        search_page(["p2"], "tok")
      ]

      for bad_page <- bad_pages do
        client = stub_responses([search_page(["p1"], "tok"), bad_page])
        {:ok, page} = ProductService.search(client, %{query: "active:'true'"})

        {items, _error} = page |> SearchResult.auto_paging_stream(client) |> collect_until_raise()

        assert items == ["p1", "p2"]
      end
    end

    test "raises when has_more is true but next_page is nil" do
      Stripe.Test.stub(fn _req ->
        flunk("should not fetch another page")
      end)

      page = %SearchResult{
        object: "search_result",
        data: [%Stripe.Resources.Charge{id: "ch_1"}],
        has_more: true,
        url: "/v1/charges/search",
        next_page: nil,
        total_count: 1
      }

      client = Stripe.Test.client("sk_test_123")

      {items, error} = page |> SearchResult.auto_paging_stream(client) |> collect_until_raise()

      assert items == ["ch_1"]
      assert error.message =~ "next_page"
    end
  end

  # -- V2 ListObject auto-paging ----------------------------------------------

  describe "V2.ListObject.auto_paging_stream/3" do
    test "single page (next_page_url: nil) yields items and stops" do
      Stripe.Test.stub(fn _req ->
        flunk("should not fetch another page")
      end)

      page = %V2.ListObject{
        data: [
          %Stripe.Resources.V2.Billing.MeterEvent{
            identifier: "id_1",
            event_name: "api_calls"
          }
        ],
        next_page_url: nil
      }

      client = Stripe.Test.client("sk_test_123")
      items = page |> V2.ListObject.auto_paging_stream(client) |> Enum.to_list()

      assert [_] = items
    end

    test "multi-page iteration uses next_page_url" do
      Process.put(:page_call, 0)

      Stripe.Test.stub(fn %{url: url} ->
        call = Process.get(:page_call)
        Process.put(:page_call, call + 1)

        case call do
          0 ->
            assert url =~ "/v2/billing/meter_events?page=2"

            {200, [],
             JSON.encode!(%{
               "data" => [
                 %{
                   "object" => "v2.billing.meter_event",
                   "identifier" => "id_3",
                   "event_name" => "api_calls"
                 }
               ],
               "next_page_url" => nil
             })}

          _ ->
            flunk("should not fetch more pages")
        end
      end)

      page = %V2.ListObject{
        data: [
          %Stripe.Resources.V2.Billing.MeterEvent{
            identifier: "id_1",
            event_name: "api_calls"
          },
          %Stripe.Resources.V2.Billing.MeterEvent{
            identifier: "id_2",
            event_name: "api_calls"
          }
        ],
        next_page_url: "https://api.stripe.com/v2/billing/meter_events?page=2"
      }

      client = Stripe.Test.client("sk_test_123")
      items = page |> V2.ListObject.auto_paging_stream(client) |> Enum.to_list()

      assert [_, _, _] = items
      assert Process.get(:page_call) == 1
    end

    test "raises the API error of a later page after yielding the items before it" do
      client = stub_responses([unauthorized()])

      page = %V2.ListObject{
        data: [%{id: "id_1"}],
        next_page_url: "https://api.stripe.com/v2/core/accounts?page=2"
      }

      {items, error} = page |> V2.ListObject.auto_paging_stream(client) |> collect_until_raise()

      assert items == ["id_1"]
      assert error.type == :authentication_error
    end

    test "raises when next_page_url leads to the page it is on" do
      event = %{object: "v2.core.event", id: "id_1"}
      page = json(%{data: [event], next_page_url: "https://api.stripe.com/v2/x?limit=1"})
      client = stub_responses([page, page, page])

      # The params are part of the page's address: with limit=1 the first page repeats.
      for {params, items} <- [{%{limit: 1}, ["id_1"]}, {%{}, ["id_1", "id_1"]}] do
        {:ok, first} =
          Stripe.Client.request(client, :get, "/v2/x", params: params)

        assert {^items, _error} =
                 first |> V2.ListObject.auto_paging_stream(client) |> collect_until_raise()
      end
    end

    test "tells pages apart by the names and values of their params" do
      page = fn id, next ->
        json(%{data: [%{object: "v2.core.event", id: id}], next_page_url: next})
      end

      stream = fn sent, next ->
        client = stub_responses([page.("id_1", "/v2/x?" <> next), page.("id_2", nil)])
        {:ok, first} = Stripe.Client.request(client, :get, "/v2/x?" <> sent)
        V2.ListObject.auto_paging_stream(first, client)
      end

      # The same page: another order, and another encoding.
      for {sent, next} <- [{"page=a&limit=1", "limit=1&page=a"}, {"t%5Bgt%5D=a%2fb", "t[gt]=a/b"}] do
        assert {["id_1"], _error} = collect_until_raise(stream.(sent, next))
      end

      # Another page: "?" is part of the value, and repeated params have an order.
      for {sent, next} <- [{"page=x?a?b", "page=x?b?a"}, {"page=a&page=b", "page=b&page=a"}] do
        assert ["id_1", "id_2"] = sent |> stream.(next) |> Enum.map(& &1.id)
      end
    end

    test "follows next_page_url when params overrode the query of the first path" do
      event = %{object: "v2.core.event", type: "v2.core.account.created"}
      page = fn id, next -> json(%{data: [Map.put(event, :id, id)], next_page_url: next}) end

      path = "/v2/x?page=two"
      client = stub_responses([page.("id_1", path), page.("id_2", nil)])

      {:ok, first} =
        Stripe.Client.request(client, :get, path, params: %{page: "one"})

      assert [%V2CoreAccountCreatedEvent{id: "id_1"}, %V2CoreAccountCreatedEvent{id: "id_2"}] =
               first |> V2.ListObject.auto_paging_stream(client) |> Enum.to_list()
    end

    test "never sends the API key to another host" do
      client = stub_responses([])

      for url <- ["https://api.stripe.com.evil.test/v2/x?page=2", "https://evil.test/v2/x"] do
        page = %V2.ListObject{data: [%{id: "id_1"}], next_page_url: url}

        {items, error} = page |> V2.ListObject.auto_paging_stream(client) |> collect_until_raise()

        assert items == ["id_1"]
        assert error.message =~ "is not on https://api.stripe.com"
      end

      refute_received {:query, _}
    end

    test "later pages repeat the request options and follow next_page_url unchanged" do
      test = self()

      next_page_url =
        "/v2/core/accounts?page=2&limit=1" <>
          "&applied_configurations=customer&applied_configurations=merchant"

      Stripe.Test.stub(fn %{url: url, headers: headers} ->
        send(test, {:request, url, Map.new(headers)})
        next = if url =~ "page=2", do: nil, else: next_page_url
        json(%{data: [%{id: "acct_1"}], next_page_url: next})
      end)

      client = Stripe.Test.client("sk_test_123")

      {:ok, page} =
        Stripe.Client.request(client, :get, "/v2/core/accounts",
          params: %{limit: 1, applied_configurations: ["customer", "merchant"]},
          stripe_context: "ctx_1"
        )

      assert [_, _] = page |> V2.ListObject.auto_paging_stream(client) |> Enum.to_list()

      assert_received {:request, _first, _headers}
      assert_received {:request, second, %{"stripe-context" => "ctx_1"}}
      assert second == "https://api.stripe.com" <> next_page_url
    end

    test "three-page V2 iteration" do
      Process.put(:page_call, 0)

      Stripe.Test.stub(fn _req ->
        call = Process.get(:page_call)
        Process.put(:page_call, call + 1)

        case call do
          0 ->
            {200, [],
             JSON.encode!(%{
               "data" => [
                 %{
                   "object" => "v2.billing.meter_event",
                   "identifier" => "id_2",
                   "event_name" => "x"
                 }
               ],
               "next_page_url" => "https://api.stripe.com/v2/billing/meter_events?page=3"
             })}

          1 ->
            {200, [],
             JSON.encode!(%{
               "data" => [
                 %{
                   "object" => "v2.billing.meter_event",
                   "identifier" => "id_3",
                   "event_name" => "x"
                 }
               ],
               "next_page_url" => nil
             })}
        end
      end)

      page = %V2.ListObject{
        data: [%Stripe.Resources.V2.Billing.MeterEvent{identifier: "id_1", event_name: "x"}],
        next_page_url: "https://api.stripe.com/v2/billing/meter_events?page=2"
      }

      client = Stripe.Test.client("sk_test_123")
      items = page |> V2.ListObject.auto_paging_stream(client) |> Enum.to_list()

      alias Stripe.Resources.V2.Billing.MeterEvent

      assert [%MeterEvent{}, %MeterEvent{identifier: "id_2"}, %MeterEvent{identifier: "id_3"}] =
               items

      assert Process.get(:page_call) == 2
    end
  end
end
