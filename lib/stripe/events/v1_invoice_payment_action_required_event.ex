# File generated from our OpenAPI spec
defmodule Stripe.Events.V1InvoicePaymentActionRequiredEvent do
  @moduledoc """
  Occurs whenever an invoice payment attempt requires further user action to complete.
  """

  defstruct [
    :changes,
    :context,
    :created,
    :data,
    :id,
    :livemode,
    :object,
    :reason,
    :related_object,
    :snapshot_event,
    :type
  ]

  def lookup_type, do: "v1.invoice.payment_action_required"

  def __nested_fields__ do
    %{
      "changes" => %{fields: %{"after" => :raw, "before" => :raw}},
      "data" => :raw,
      "reason" => %{
        fields: %{
          "request" => %{fields: %{"id" => :scalar, "idempotency_key" => :scalar}},
          "type" => :scalar
        }
      },
      "related_object" => %{fields: %{"id" => :scalar, "type" => :scalar, "url" => :scalar}}
    }
  end

  def fetch_related_object(%__MODULE__{related_object: %{url: url}} = event, client) do
    opts =
      case Map.get(event, :context) do
        nil -> []
        ctx -> [stripe_context: ctx]
      end

    Stripe.Client.request(client, :get, url, opts)
  end
end
