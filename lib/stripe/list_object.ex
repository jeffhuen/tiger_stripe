defmodule Stripe.Pagination do
  @moduledoc false

  alias Stripe.{Client, Error}

  # `next_page` runs only once the items before it are consumed, so when it
  # raises, the caller has already received every earlier item.
  @spec stream(page, (page -> Enumerable.t()), (page -> page | nil)) :: Enumerable.t()
        when page: struct()
  def stream(page, items, next_page) do
    page
    |> Stream.iterate(next_page)
    |> Stream.take_while(& &1)
    |> Stream.flat_map(items)
  end

  # The options of the request that returned `page`, with the caller's on top.
  @spec request_opts(struct(), keyword()) :: keyword()
  def request_opts(page, opts) do
    params =
      Client.merge_params(
        Keyword.get(page.request_opts, :params, %{}),
        Keyword.get(opts, :params, %{})
      )

    page.request_opts |> Keyword.merge(opts) |> Keyword.put(:params, params)
  end

  # A page that continues with the request it came from would repeat without end.
  @spec ensure_progress!(String.t() | nil, String.t()) :: :ok
  def ensure_progress!(sent, next) when sent == next do
    raise page_error("The page continues with its own request again (#{inspect(next)})")
  end

  def ensure_progress!(_sent, _next), do: :ok

  # A param of the request that returned `page`.
  @spec sent_param(struct(), String.t()) :: term()
  def sent_param(page, name) do
    page.request_opts |> Keyword.get(:params, %{}) |> Client.merge_params(%{}) |> Map.get(name)
  end

  @spec fetch!(Client.t(), module(), String.t(), keyword()) :: struct()
  def fetch!(client, module, url, opts) do
    path = path!(client, url)

    case Client.request(client, :get, path, opts) do
      {:ok, %{__struct__: ^module} = page} -> page
      {:ok, _other} -> raise page_error("GET #{path} did not return a #{inspect(module)}")
      {:error, error} -> raise error
    end
  end

  @spec page_error(String.t()) :: Error.t()
  def page_error(message), do: %Error{type: :api_error, message: message}

  # The request carries the API key, so it must never follow a url to another host.
  @spec path!(Client.t(), String.t()) :: String.t()
  def path!(_client, "/" <> _ = path), do: path

  def path!(client, url) do
    base = String.trim_trailing(client.api_base, "/")

    if String.starts_with?(url, base <> "/"),
      do: String.replace_prefix(url, base, ""),
      else: raise(page_error("Page url #{inspect(url)} is not on #{base}"))
  end
end

defmodule Stripe.ListObject do
  @moduledoc """
  Represents a V1 paginated list response (`object: "list"`).

  `:request_opts` holds the options of the request that returned the page, so
  that auto-paging can repeat them. `inspect/2` leaves it out because it can
  hold an API key.

  ## Auto-paging

      client = Stripe.client("sk_test_...")
      {:ok, page} = Stripe.Client.request(client, :get, "/v1/charges")

      page
      |> Stripe.ListObject.auto_paging_stream(client)
      |> Enum.take(50)
  """

  alias Stripe.{Client, Pagination}

  @type t :: %__MODULE__{
          object: String.t() | nil,
          data: [struct() | map()] | nil,
          has_more: boolean() | nil,
          url: String.t() | nil,
          next_page_token: String.t() | nil,
          request_opts: keyword()
        }

  @derive {Inspect, except: [:request_opts]}
  defstruct [:object, :data, :has_more, :url, :next_page_token, request_opts: []]

  @doc """
  Returns a lazy `Stream` that yields every item across all pages.

  Later pages repeat the first request: its params (filters, `limit`,
  `expand`) and its options, such as `:stripe_account`. Only the cursor moves.
  `opts` are merged over them, and `opts[:params]` over the params. Pass the
  client that made the first request.

  Also accepts a list nested in another object, such as `subscription.items`.
  Such a list does not know its request, so pass options like `:stripe_account`
  in `opts`.

  A list requested with `ending_before` (and no `starting_after`) is walked
  backwards, from older to newer items, as stripe-ruby does.

  Each page is fetched only when the stream reaches it. Raises `Stripe.Error`
  if a page cannot be fetched, does not say whether more items follow, or leads
  back to itself. The items before that are yielded first.
  """
  @spec auto_paging_stream(t() | map(), Client.t(), keyword()) :: Enumerable.t()
  def auto_paging_stream(page, client, opts \\ [])

  def auto_paging_stream(%__MODULE__{} = page, client, opts) do
    Pagination.stream(page, &items(&1, opts), &next_page(&1, client, opts))
  end

  def auto_paging_stream(%{object: "list"} = nested_list, client, opts) do
    __MODULE__ |> struct(nested_list) |> auto_paging_stream(client, opts)
  end

  defp items(page, opts) do
    if backward?(Pagination.request_opts(page, opts)),
      do: Enum.reverse(page.data),
      else: page.data
  end

  defp next_page(%__MODULE__{has_more: true} = page, client, opts) do
    last_id = page |> items(opts) |> List.last() |> extract_id()

    if is_nil(last_id) or is_nil(page.url) do
      raise Pagination.page_error(
              "List page has has_more: true but no item id or url to continue from " <>
                "(url: #{inspect(page.url)})"
            )
    end

    opts = Pagination.request_opts(page, opts)
    cursor = if backward?(opts), do: "ending_before", else: "starting_after"
    Pagination.ensure_progress!(Pagination.sent_param(page, cursor), last_id)
    Pagination.fetch!(client, __MODULE__, page.url, put_in(opts, [:params, cursor], last_id))
  end

  defp next_page(%__MODULE__{has_more: false}, _client, _opts), do: nil

  defp next_page(page, _client, _opts) do
    raise Pagination.page_error("List page has has_more: #{inspect(page.has_more)}")
  end

  defp backward?(opts) do
    opts[:params]["ending_before"] != nil and opts[:params]["starting_after"] == nil
  end

  defp extract_id(%{id: id}) when is_binary(id), do: id
  defp extract_id(%{"id" => id}) when is_binary(id), do: id
  defp extract_id(_), do: nil
end

defmodule Stripe.SearchResult do
  @moduledoc """
  Represents a V1 search result response (`object: "search_result"`).

  `:request_opts` holds the options of the request that returned the page, so
  that auto-paging can repeat them. `inspect/2` leaves it out because it can
  hold an API key.

  ## Auto-paging

      {:ok, page} = Stripe.Client.request(client, :get, "/v1/charges/search",
        params: %{"query" => "status:'succeeded'"})

      page
      |> Stripe.SearchResult.auto_paging_stream(client)
      |> Enum.to_list()
  """

  alias Stripe.{Client, Pagination}

  @type t :: %__MODULE__{
          object: String.t() | nil,
          data: [struct() | map()] | nil,
          has_more: boolean() | nil,
          url: String.t() | nil,
          next_page: String.t() | nil,
          total_count: integer() | nil,
          request_opts: keyword()
        }

  @derive {Inspect, except: [:request_opts]}
  defstruct [:object, :data, :has_more, :url, :next_page, :total_count, request_opts: []]

  @doc """
  Returns a lazy `Stream` that yields every item across all search result pages.

  Later pages repeat the first request: its params, including `query`, and its
  options, such as `:stripe_account`. Only the `page` token changes. `opts` are
  merged over them, and `opts[:params]` over the params. Pass the client that
  made the first request.

  Each page is fetched only when the stream reaches it. Raises `Stripe.Error`
  if a page cannot be fetched, does not say whether more items follow, or leads
  back to itself. The items before that are yielded first.
  """
  @spec auto_paging_stream(t(), Client.t(), keyword()) :: Enumerable.t()
  def auto_paging_stream(%__MODULE__{} = page, client, opts \\ []) do
    Pagination.stream(page, & &1.data, &next_page(&1, client, opts))
  end

  defp next_page(%__MODULE__{has_more: true} = page, client, opts) do
    if is_nil(page.next_page) or is_nil(page.url) do
      raise Pagination.page_error(
              "Search page has has_more: true but no next_page or url to continue from " <>
                "(url: #{inspect(page.url)})"
            )
    end

    Pagination.ensure_progress!(Pagination.sent_param(page, "page"), page.next_page)

    opts = page |> Pagination.request_opts(opts) |> put_in([:params, "page"], page.next_page)
    Pagination.fetch!(client, __MODULE__, page.url, opts)
  end

  defp next_page(%__MODULE__{has_more: false}, _client, _opts), do: nil

  defp next_page(page, _client, _opts) do
    raise Pagination.page_error("Search page has has_more: #{inspect(page.has_more)}")
  end
end

defmodule Stripe.V2.ListObject do
  @moduledoc """
  Represents a V2 paginated list response (detected by `next_page_url` key).

  `:request_opts` holds the options of the request that returned the page, so
  that auto-paging can repeat them. `inspect/2` leaves it out because it can
  hold an API key.

  ## Auto-paging

      {:ok, page} = Stripe.Client.request(client, :get, "/v2/core/events",
        api_mode: :v2)

      page
      |> Stripe.V2.ListObject.auto_paging_stream(client)
      |> Enum.take(100)
  """

  alias Stripe.{Client, Pagination}

  @type t :: %__MODULE__{
          object: String.t() | nil,
          data: [struct() | map()] | nil,
          next_page_url: String.t() | nil,
          previous_page_url: String.t() | nil,
          request_opts: keyword()
        }

  @derive {Inspect, except: [:request_opts]}
  defstruct [:object, :data, :next_page_url, :previous_page_url, request_opts: []]

  @doc """
  Returns a lazy `Stream` that yields every item across all V2 pages.

  Follows `next_page_url`, which already holds the params of the first request.
  Later pages also repeat the options of that request, such as
  `:stripe_context`. `opts` are merged over them. Pass the client that made the
  first request.

  Each page is fetched only when the stream reaches it. Raises `Stripe.Error`
  if a page cannot be fetched or leads back to itself. The items before that are
  yielded first.
  """
  @spec auto_paging_stream(t(), Client.t(), keyword()) :: Enumerable.t()
  def auto_paging_stream(%__MODULE__{} = page, client, opts \\ []) do
    Pagination.stream(page, & &1.data, &next_page(&1, client, opts))
  end

  defp next_page(%__MODULE__{next_page_url: nil}, _client, _opts), do: nil

  defp next_page(%__MODULE__{next_page_url: url} = page, client, opts) do
    path = Pagination.path!(client, url)
    Pagination.ensure_progress!(page.request_opts[:path], path)

    opts =
      page.request_opts
      |> Keyword.delete(:params)
      |> Keyword.merge(opts)
      |> Keyword.put(:api_mode, :v2)

    Pagination.fetch!(client, __MODULE__, path, opts)
  end
end
