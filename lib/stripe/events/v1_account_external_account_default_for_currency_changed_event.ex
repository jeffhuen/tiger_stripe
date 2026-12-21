# File generated from our OpenAPI spec
defmodule Stripe.Events.V1AccountExternalAccountDefaultForCurrencyChangedEvent do
  @moduledoc """
  Occurs whenever an external account's default_for_currency value changes.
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

  def lookup_type, do: "v1.account.external_account.default_for_currency_changed"
end
