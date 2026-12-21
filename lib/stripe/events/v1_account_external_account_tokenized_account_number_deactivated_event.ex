# File generated from our OpenAPI spec
defmodule Stripe.Events.V1AccountExternalAccountTokenizedAccountNumberDeactivatedEvent do
  @moduledoc """
  Occurs whenever an external account's tokenized account number is deactivated.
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

  def lookup_type, do: "v1.account.external_account.tokenized_account_number_deactivated"
end
