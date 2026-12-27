# File generated from our OpenAPI spec
defmodule Stripe.Events.V1CustomerSourceExpirationChangedEvent do
  @moduledoc """
  Occurs whenever a card attached to a customer has its expiration date updated.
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

  def lookup_type, do: "v1.customer.source.expiration_changed"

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
