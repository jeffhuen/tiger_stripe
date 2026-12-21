# File generated from our OpenAPI spec
defmodule Stripe.Events.V1ReserveHoldReleaseScheduleChangedEvent do
  @moduledoc """
  Occurs when the release schedule for a reserve hold changes.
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

  def lookup_type, do: "v1.reserve.hold.release_schedule_changed"
end
