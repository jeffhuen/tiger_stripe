# File generated from our OpenAPI spec
defmodule Stripe.Events.V1CustomerSourceTokenizedAccountNumberDeactivatedEvent do
  @moduledoc """
  Occurs whenever a bank account's tokenized account number attached to a customer is deactivated.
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

  def lookup_type, do: "v1.customer.source.tokenized_account_number_deactivated"
end
