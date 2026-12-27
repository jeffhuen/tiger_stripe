# File generated from our OpenAPI spec
defmodule Stripe.Events.V1IssuingTransactionPurchaseDetailsReceiptUpdatedEvent do
  @moduledoc """
  Occurs whenever an issuing transaction is updated with receipt data.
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

  def lookup_type, do: "v1.issuing_transaction.purchase_details_receipt_updated"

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
end
