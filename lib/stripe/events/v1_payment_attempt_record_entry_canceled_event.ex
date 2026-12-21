# File generated from our OpenAPI spec
defmodule Stripe.Events.V1PaymentAttemptRecordEntryCanceledEvent do
  @moduledoc """
  Occurs whenever a payment attempt is canceled.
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

  def lookup_type, do: "v1.payment_attempt_record_entry.canceled"
end
