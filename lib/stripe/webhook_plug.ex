if Code.ensure_loaded?(Plug.Conn) do
  defmodule Stripe.WebhookPlug do
    @moduledoc """
    Plug for verifying Stripe webhook signatures.

    Reads the raw request body, verifies the `Stripe-Signature` header,
    deserializes the event, and assigns it to `conn.assigns.stripe_event`.

    On failure it responds and halts: 400 when verification fails or the body
    cannot be read, 408 when reading it times out, 413 when it is over
    `Plug.Conn.read_body/2`'s default limit (8 MB).

    ## Setup

    Add to your endpoint *before* `Plug.Parsers` (which consumes the body):

        plug Stripe.WebhookPlug,
          secret: {MyApp.Config, :stripe_webhook_secret, []},
          path: "/webhook/stripe"

    Or pass the secret directly for a specific endpoint:

        plug Stripe.WebhookPlug,
          secret: "whsec_other",
          path: "/webhook/stripe"

    ## Options

      * `:secret` - Signing secret (string or `{mod, fun, args}` MFA tuple).
        Required.
      * `:path` - Request path to match (string). Required.
      * `:tolerance` - Maximum event age in seconds (default: 300).
    """

    @behaviour Plug

    import Plug.Conn

    @impl true
    def init(opts) do
      unless Keyword.has_key?(opts, :path),
        do: raise(ArgumentError, "Stripe.WebhookPlug requires :path option")

      unless Keyword.has_key?(opts, :secret),
        do: raise(ArgumentError, "Stripe.WebhookPlug requires :secret option")

      opts
    end

    @impl true
    def call(conn, opts) do
      if webhook_path?(conn, Keyword.fetch!(opts, :path)) do
        verify_and_assign(conn, opts)
      else
        conn
      end
    end

    # Routers match decoded segments, so "/webhook/stripe/" and "/webhook/%73tripe" reach
    # the controller too. Comparing `request_path` would let them skip verification.
    defp webhook_path?(conn, path) do
      decode_segments(conn.script_name ++ conn.path_info) ==
        path |> String.split("/", trim: true) |> decode_segments()
    end

    defp decode_segments(segments), do: Enum.map(segments, &URI.decode/1)

    defp verify_and_assign(conn, opts) do
      secret = resolve_secret(opts)
      tolerance = Keyword.get(opts, :tolerance, 300)

      with {:ok, body, conn} <- read_body(conn),
           {:ok, sig_header} <- get_sig_header(conn),
           {:ok, event} <-
             Stripe.Webhook.construct_event(body, sig_header, secret, tolerance: tolerance) do
        assign(conn, :stripe_event, event)
      else
        {:more, _partial_body, conn} ->
          reject(conn, 413, "Webhook body too large")

        {:error, %Stripe.Error{message: message}} ->
          reject(conn, 400, message || "Webhook verification failed")

        {:error, :timeout} ->
          reject(conn, 408, "Timed out reading webhook body")

        {:error, _reason} ->
          reject(conn, 400, "Could not read webhook body")
      end
    end

    defp reject(conn, status, message) do
      conn
      |> put_resp_content_type("text/plain")
      |> send_resp(status, message)
      |> halt()
    end

    defp get_sig_header(conn) do
      case get_req_header(conn, "stripe-signature") do
        [header | _] ->
          {:ok, header}

        [] ->
          {:error,
           %Stripe.Error{
             type: :signature_verification_error,
             message: "Missing Stripe-Signature header"
           }}
      end
    end

    defp resolve_secret(opts) do
      opts
      |> Keyword.fetch!(:secret)
      |> resolve_secret_value()
    end

    defp resolve_secret_value({mod, fun, args}), do: apply(mod, fun, args)
    defp resolve_secret_value(secret) when is_binary(secret), do: secret
  end
end
