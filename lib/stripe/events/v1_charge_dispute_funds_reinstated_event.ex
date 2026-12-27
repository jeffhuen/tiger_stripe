# File generated from our OpenAPI spec
defmodule Stripe.Events.V1ChargeDisputeFundsReinstatedEvent do
  @moduledoc """
  Occurs when funds are reinstated to your account after a dispute is closed. This includes [partially refunded payments](https://docs.stripe.com/disputes#disputes-on-partially-refunded-payments).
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

  def lookup_type, do: "v1.charge.dispute.funds_reinstated"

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
