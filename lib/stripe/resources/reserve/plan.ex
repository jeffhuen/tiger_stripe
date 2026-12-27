# File generated from our OpenAPI spec
defmodule Stripe.Resources.Reserve.Plan do
  @moduledoc """
  ReservePlan

  ReservePlans are used to automatically place holds on a merchant's funds until the plan expires. It takes a portion of each incoming Charge (including those resulting from a Transfer from a platform account).
  """

  @typedoc """
  * `collection_threshold` - The amount, in the smallest unit of the plan's currency, at or above which the plan pauses collection. Stripe compares the threshold with the amount in the plan's destination balance in that currency. The plan stays `active` and resumes collection when the balance falls below the threshold. Omitted if no threshold is set. The plan may briefly collect above the threshold while the collection status update propagates.
  * `created` - Time at which the object was created. Measured in seconds since the Unix epoch. Format: Unix timestamp.
  * `created_by` - Indicates which party created this ReservePlan. Possible values: `application`, `stripe`.
  * `currency` - Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies). An unset currency indicates that the plan applies to all currencies. Format: ISO 4217 currency code. Nullable.
  * `destination` - The balance destination to which the reserved funds are sent. Possible values: `other`, `risk_reserved`, `settlement_reserved`.
  * `disabled_at` - Time at which the ReservePlan was disabled. Format: Unix timestamp. Nullable.
  * `fixed_release` - Expandable.
  * `id` - Unique identifier for the object. Max length: 5000.
  * `livemode` - If the object exists in live mode, the value is `true`. Otherwise, the value is `false`, including for objects in a sandbox.
  * `manual_release` - Expandable.
  * `metadata` - Set of [key-value pairs](https://docs.stripe.com/api/metadata) that you can attach to an object. This can be useful for storing additional information about the object in a structured format.
  * `object` - String representing the object's type. Objects of the same type share the same value. Possible values: `reserve.plan`.
  * `percent` - The percent of each Charge to reserve.
  * `rolling_release` - Expandable.
  * `status` - The current status of the ReservePlan. The ReservePlan only affects charges if it is `active`. Possible values: `active`, `disabled`, `expired`, `other`.
  * `type` - The type of the ReservePlan. Possible values: `fixed_release`, `manual_release`, `other`, `rolling_release`.
  """
  @type t :: %__MODULE__{}

  defstruct [
    :collection_threshold,
    :created,
    :created_by,
    :currency,
    :destination,
    :disabled_at,
    :fixed_release,
    :id,
    :livemode,
    :manual_release,
    :metadata,
    :object,
    :percent,
    :rolling_release,
    :status,
    :type
  ]

  @object_name "reserve.plan"
  def object_name, do: @object_name

  def expandable_fields, do: ["fixed_release", "manual_release", "rolling_release"]

  def __nested_fields__ do
    %{
      "fixed_release" => %{
        fields: %{
          "release_after" => :scalar,
          "scheduled_release" => :scalar
        }
      },
      "rolling_release" => %{
        fields: %{
          "days_after_charge" => :scalar,
          "expires_on" => :scalar
        }
      },
      "manual_release" => :raw,
      "metadata" => :raw
    }
  end
end
