# File generated from our OpenAPI spec
defmodule Stripe.Events.V1PaymentAttemptRecordEntryRefundFailedEvent do
  @moduledoc """
  Occurs whenever a refund against a payment attempt fails.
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

  def lookup_type, do: "v1.payment_attempt_record_entry.refund_failed"
end
