# File generated from our OpenAPI spec
defmodule Stripe.Events.V1InvoiceitemCreatedEvent do
  @moduledoc """
  Occurs whenever an invoice item is created.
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

  def lookup_type, do: "v1.invoiceitem.created"

  def __nested_fields__ do
    %{
      "changes" => :raw,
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
end
