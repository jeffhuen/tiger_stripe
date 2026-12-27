# File generated from our OpenAPI spec
defmodule Stripe.Events.V1IssuingCardOnlinePinActiveEvent do
  @moduledoc """
  Occurs whenever a card's online PIN becomes active.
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

  def lookup_type, do: "v1.issuing_card.online_pin_active"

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
