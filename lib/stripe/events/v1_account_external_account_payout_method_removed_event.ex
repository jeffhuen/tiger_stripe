# File generated from our OpenAPI spec
defmodule Stripe.Events.V1AccountExternalAccountPayoutMethodRemovedEvent do
  @moduledoc """
  Occurs whenever an external account is removed as a payout method.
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

  def lookup_type, do: "v1.account.external_account.payout_method_removed"
end
