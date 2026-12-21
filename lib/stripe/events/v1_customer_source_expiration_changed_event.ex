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
    :snapshot_event,
    :type
  ]

  def lookup_type, do: "v1.customer.source.expiration_changed"
end
