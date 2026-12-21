# File generated from our OpenAPI spec
defmodule Stripe.Events.V1SourceTransactionPendingEvent do
  @moduledoc """
  Occurs whenever a source transaction is received in pending state.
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

  def lookup_type, do: "v1.source.transaction.pending"
end
