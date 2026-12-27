# File generated from our OpenAPI spec
defmodule Stripe.Resources.Coupon do
  @moduledoc """
  Coupon

  A coupon defines a fixed or custom discount. Fixed discounts take a percentage or amount off, while
  [custom coupons](https://docs.stripe.com/billing/subscriptions/script-coupons) use scripts to calculate discounts dynamically for subscriptions and invoices.
  You can apply coupons to customers' [subscriptions](https://docs.stripe.com/api#subscriptions), [invoices](https://docs.stripe.com/api#invoices),
  [Checkout Sessions](https://docs.stripe.com/api/checkout/sessions), [quotes](https://docs.stripe.com/api#quotes), and other supported billing objects.
  The optional [applies_to.products](https://docs.stripe.com/api/coupons/object#coupon_object-applies_to-products) property limits which product line items are eligible for the discount, independently of where you apply the coupon.
  Coupons don't work with conventional one-off [charges](https://docs.stripe.com/api/charges/create) or [payment intents](https://docs.stripe.com/api/payment_intents).
  """

  @typedoc """
  * `amount_off` - Amount (in the `currency` specified) that will be taken off the subtotal of any invoices for this customer. Nullable.
  * `applies_to` - Expandable.
  * `created` - Time at which the object was created. Measured in seconds since the Unix epoch. Format: Unix timestamp.
  * `currency` - If `amount_off` has been set, the three-letter [ISO code for the currency](https://stripe.com/docs/currencies) of the amount to take off. Format: ISO 4217 currency code. Nullable.
  * `currency_options` - Coupons defined in each available currency option. Each key must be a three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html) and a [supported currency](https://stripe.com/docs/currencies). Expandable.
  * `deleted` - Always true for a deleted object Possible values: `true`.
  * `duration` - One of `forever`, `once`, or `repeating`. Describes how long a customer who applies this coupon will get the discount. Possible values: `forever`, `once`, `repeating`.
  * `duration_in_months` - If `duration` is `repeating`, the number of months the coupon applies. Null if coupon `duration` is `forever` or `once`. Nullable.
  * `id` - Unique identifier for the object. Max length: 5000.
  * `livemode` - If the object exists in live mode, the value is `true`. Otherwise, the value is `false`, including for objects in a sandbox.
  * `max_redemptions` - Maximum number of times this coupon can be redeemed, in total, across all customers, before it is no longer valid. Nullable.
  * `metadata` - Set of [key-value pairs](https://docs.stripe.com/api/metadata) that you can attach to an object. This can be useful for storing additional information about the object in a structured format. Nullable.
  * `name` - Name of the coupon displayed to customers on for instance invoices or receipts. Max length: 5000. Nullable.
  * `object` - String representing the object's type. Objects of the same type share the same value. Possible values: `coupon`.
  * `percent_off` - Percent that will be taken off the subtotal of any invoices for this customer for the duration of the coupon. For example, a coupon with percent_off of 50 will make a $ (or local equivalent)100 invoice $ (or local equivalent)50 instead. Nullable.
  * `redeem_by` - Date after which the coupon can no longer be redeemed. Format: Unix timestamp. Nullable.
  * `times_redeemed` - Number of times this coupon has been applied to a customer.
  * `valid` - Taking account of the above properties, whether this coupon can still be applied to a customer.
  """
  @type t :: %__MODULE__{}

  defstruct [
    :amount_off,
    :applies_to,
    :created,
    :currency,
    :currency_options,
    :deleted,
    :duration,
    :duration_in_months,
    :id,
    :livemode,
    :max_redemptions,
    :metadata,
    :name,
    :object,
    :percent_off,
    :redeem_by,
    :times_redeemed,
    :valid
  ]

  @object_name "coupon"
  def object_name, do: @object_name

  def expandable_fields, do: ["applies_to", "currency_options"]

  def __nested_fields__ do
    %{
      "applies_to" => %{
        fields: %{
          "products" => {:list, :scalar}
        }
      },
      "currency_options" => :raw,
      "metadata" => :raw
    }
  end
end
