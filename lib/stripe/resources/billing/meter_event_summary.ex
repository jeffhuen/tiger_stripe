# File generated from our OpenAPI spec
defmodule Stripe.Resources.Billing.MeterEventSummary do
  @moduledoc """
  Billing Meter Event Summary

  A billing meter event summary represents an aggregated view of a customer's billing meter events within a specified timeframe. It indicates how much
  usage was accrued by a customer for that period.

  Note: Meters events are aggregated asynchronously so the meter event summaries provide an eventually consistent view of the reported usage.
  """

  @typedoc """
  * `aggregated_value` - Aggregated value of all the events within `start_time` (inclusive) and `end_time` (exclusive). The aggregation strategy is defined on meter via `default_aggregation`.
  * `end_time` - End timestamp for this event summary (exclusive). Must be aligned with minute boundaries. Format: Unix timestamp.
  * `id` - Unique identifier for the object. Max length: 5000.
  * `livemode` - If the object exists in live mode, the value is `true`. Otherwise, the value is `false`, including for objects in a sandbox.
  * `meter` - The meter associated with this event summary. Max length: 5000.
  * `object` - String representing the object's type. Objects of the same type share the same value. Possible values: `billing.meter_event_summary`.
  * `start_time` - Start timestamp for this event summary (inclusive). Must be aligned with minute boundaries. Format: Unix timestamp.
  """
  @type t :: %__MODULE__{}

  defstruct [:aggregated_value, :end_time, :id, :livemode, :meter, :object, :start_time]

  @object_name "billing.meter_event_summary"
  def object_name, do: @object_name
end
