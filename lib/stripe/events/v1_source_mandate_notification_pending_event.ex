# File generated from our OpenAPI spec
defmodule Stripe.Events.V1SourceMandateNotificationPendingEvent do
  @moduledoc """
  Occurs whenever a source mandate notification is created in pending state.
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

  def lookup_type, do: "v1.source.mandate_notification.pending"
end
