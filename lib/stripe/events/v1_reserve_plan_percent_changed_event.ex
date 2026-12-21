# File generated from our OpenAPI spec
defmodule Stripe.Events.V1ReservePlanPercentChangedEvent do
  @moduledoc """
  Occurs when the reserve percentage per charge on a reserve plan changes.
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

  def lookup_type, do: "v1.reserve.plan.percent_changed"
end
