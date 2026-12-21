# File generated from our OpenAPI spec
defmodule Stripe.Events.V1PaymentAttemptRecordEntryGuaranteedEvent do
  @moduledoc """
  Occurs whenever a payment attempt reaches guaranteed status.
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

  def lookup_type, do: "v1.payment_attempt_record_entry.guaranteed"
end
