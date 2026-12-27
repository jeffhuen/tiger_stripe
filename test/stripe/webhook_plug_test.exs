defmodule Stripe.WebhookPlugTest do
  use ExUnit.Case, async: false
  import Plug.Test
  import Plug.Conn

  alias Stripe.{Webhook, WebhookPlug}

  defmodule FailingBodyAdapter do
    def read_req_body(reason, _opts), do: {:error, reason}
    def send_resp(reason, _status, _headers, body), do: {:ok, body, reason}
  end

  @secret "whsec_test_plug_secret"
  @path "/webhook/stripe"
  @payload ~s({"id": "evt_plug", "object": "event", "type": "charge.succeeded"})

  defp signed_conn(secret \\ @secret, payload \\ @payload) do
    timestamp = System.system_time(:second)
    signature = Webhook.compute_signature(timestamp, payload, secret)
    header = "t=#{timestamp},v1=#{signature}"

    conn(:post, @path, payload)
    |> put_req_header("stripe-signature", header)
    |> put_req_header("content-type", "application/json")
  end

  # -- init/1 ----------------------------------------------------------------

  describe "init/1" do
    test "requires :path option" do
      assert_raise ArgumentError, ~r/requires :path option/, fn ->
        WebhookPlug.init(secret: "whsec_...")
      end
    end

    test "requires :secret option" do
      assert_raise ArgumentError, ~r/requires :secret option/, fn ->
        WebhookPlug.init(path: @path)
      end
    end

    test "accepts explicit :secret" do
      opts = WebhookPlug.init(secret: "whsec_...", path: @path)
      assert Keyword.get(opts, :secret) == "whsec_..."
    end
  end

  # -- secret resolution -----------------------------------------------------

  describe "explicit secret" do
    test "uses explicit :secret" do
      opts = WebhookPlug.init(secret: @secret, path: @path)
      conn = signed_conn() |> WebhookPlug.call(opts)

      refute conn.halted
      assert conn.assigns.stripe_event.id == "evt_plug"
    end

    test "assigns a V2 event as the struct of its type" do
      opts = WebhookPlug.init(secret: @secret, path: @path)
      payload = ~s({"object": "v2.core.event", "type": "v2.core.account.created"})

      conn = @secret |> signed_conn(payload) |> WebhookPlug.call(opts)

      assert %Stripe.Events.V2CoreAccountCreatedEvent{} = conn.assigns.stripe_event
    end
  end

  describe "MFA secret" do
    test "resolves secret from {mod, fun, args} tuple" do
      opts = WebhookPlug.init(secret: {__MODULE__, :test_secret, []}, path: @path)
      conn = signed_conn() |> WebhookPlug.call(opts)

      refute conn.halted
      assert conn.assigns.stripe_event.id == "evt_plug"
    end
  end

  # -- plug behavior ---------------------------------------------------------

  describe "call/2" do
    test "assigns stripe_event on valid signature" do
      opts = WebhookPlug.init(secret: @secret, path: @path)
      conn = signed_conn() |> WebhookPlug.call(opts)

      refute conn.halted
      assert %Stripe.Resources.Event{} = conn.assigns.stripe_event
      assert conn.assigns.stripe_event.type == "charge.succeeded"
    end

    test "returns 400 on invalid signature" do
      opts = WebhookPlug.init(secret: @secret, path: @path)
      conn = signed_conn("whsec_wrong") |> WebhookPlug.call(opts)

      assert conn.halted
      assert conn.status == 400
    end

    test "returns 400 on missing signature header" do
      opts = WebhookPlug.init(secret: @secret, path: @path)

      conn =
        conn(:post, @path, @payload)
        |> put_req_header("content-type", "application/json")
        |> WebhookPlug.call(opts)

      assert conn.halted
      assert conn.status == 400
      assert conn.resp_body =~ "Missing Stripe-Signature"
    end

    test "returns 413 when the body is over the read limit" do
      opts = WebhookPlug.init(secret: @secret, path: @path)
      conn = conn(:post, @path, String.duplicate("a", 8_000_001)) |> WebhookPlug.call(opts)

      assert conn.halted
      assert conn.status == 413
    end

    test "returns 408 or 400 when the body cannot be read" do
      opts = WebhookPlug.init(secret: @secret, path: @path)

      for {reason, status} <- [timeout: 408, closed: 400] do
        conn = %{signed_conn() | adapter: {FailingBodyAdapter, reason}} |> WebhookPlug.call(opts)

        assert conn.halted
        assert conn.status == status
      end
    end

    test "verifies every spelling of the path that a router would match" do
      opts = WebhookPlug.init(secret: @secret, path: @path)

      for path <- ["/webhook/stripe/", "/webhook//stripe", "/webhook/%73tripe"] do
        conn = conn(:post, path, @payload) |> WebhookPlug.call(opts)

        assert conn.halted
        assert conn.status == 400
      end
    end

    test "passes through non-matching paths" do
      opts = WebhookPlug.init(secret: @secret, path: @path)

      conn =
        conn(:post, "/other/path", "")
        |> WebhookPlug.call(opts)

      refute conn.halted
      refute Map.has_key?(conn.assigns, :stripe_event)

      refute WebhookPlug.call(conn(:get, "/webhook/%zz"), opts).halted
    end
  end

  # Helper for MFA secret tests
  def test_secret, do: @secret
end
