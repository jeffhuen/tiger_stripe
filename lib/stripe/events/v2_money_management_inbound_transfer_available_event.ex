# File generated from our OpenAPI spec
defmodule Stripe.Events.V2MoneyManagementInboundTransferAvailableEvent do
  @moduledoc """
  Occurs when an InboundTransfer's funds are made available.
  """

  @typedoc """
  * `transaction_id` - The transaction ID of the received credit.
  """
  @type data :: %{
          optional(:transaction_id) => term() | nil,
          optional(String.t()) => term()
        }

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

  def lookup_type, do: "v2.money_management.inbound_transfer.available"

  def __nested_fields__ do
    %{
      "changes" => :raw,
      "data" => %{fields: %{"transaction_id" => :scalar}},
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
