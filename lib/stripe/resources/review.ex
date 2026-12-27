# File generated from our OpenAPI spec
defmodule Stripe.Resources.Review do
  @moduledoc """
  Review

  Reviews can be used to supplement automated fraud detection with human expertise.

  Learn more about [Radar](https://stripe.com/radar) and reviewing payments
  [here](https://docs.stripe.com/radar/reviews).
  """

  @typedoc """
  * `billing_zip` - The ZIP or postal code of the card used, if applicable. Max length: 5000. Nullable.
  * `charge` - The charge associated with this review. Nullable. Expandable.
  * `closed_reason` - The reason the review was closed, or null if it has not yet been closed. One of `approved`, `refunded`, `refunded_as_fraud`, `disputed`, `redacted`, `canceled`, `payment_never_settled`, or `acknowledged`. Possible values: `acknowledged`, `approved`, `canceled`, `disputed`, `payment_never_settled`, `redacted`, `refunded`, `refunded_as_fraud`. Nullable.
  * `created` - Time at which the object was created. Measured in seconds since the Unix epoch. Format: Unix timestamp.
  * `id` - Unique identifier for the object. Max length: 5000.
  * `ip_address` - The IP address where the payment originated. Max length: 5000. Nullable.
  * `ip_address_location` - Information related to the location of the payment. Note that this information is an approximation and attempts to locate the nearest population center - it should not be used to determine a specific address. Nullable. Expandable.
  * `livemode` - If the object exists in live mode, the value is `true`. Otherwise, the value is `false`, including for objects in a sandbox.
  * `object` - String representing the object's type. Objects of the same type share the same value. Possible values: `review`.
  * `open` - If `true`, the review needs action.
  * `opened_reason` - The reason the review was opened. One of `rule` or `manual`. Possible values: `manual`, `rule`.
  * `payment_intent` - The PaymentIntent ID associated with this review, if one exists. Expandable.
  * `reason` - The reason the review is currently open or closed. One of `rule`, `manual`, `approved`, `refunded`, `refunded_as_fraud`, `disputed`, `redacted`, `canceled`, `payment_never_settled`, or `acknowledged`. Max length: 5000.
  * `session` - Information related to the browsing session of the user who initiated the payment. Nullable. Expandable.
  """
  @type t :: %__MODULE__{}

  defstruct [
    :billing_zip,
    :charge,
    :closed_reason,
    :created,
    :id,
    :ip_address,
    :ip_address_location,
    :livemode,
    :object,
    :open,
    :opened_reason,
    :payment_intent,
    :reason,
    :session
  ]

  def object_name, do: "review"

  def expandable_fields, do: ["charge", "ip_address_location", "payment_intent", "session"]

  def __nested_fields__ do
    %{
      "charge" => {:resource, Stripe.Resources.Charge},
      "ip_address_location" => %{
        fields: %{
          "city" => :scalar,
          "country" => :scalar,
          "latitude" => :scalar,
          "longitude" => :scalar,
          "region" => :scalar
        }
      },
      "payment_intent" => {:resource, Stripe.Resources.PaymentIntent},
      "session" => %{
        fields: %{
          "browser" => :scalar,
          "device" => :scalar,
          "platform" => :scalar,
          "version" => :scalar
        }
      }
    }
  end
end
