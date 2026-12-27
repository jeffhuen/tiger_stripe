# File generated from our OpenAPI spec
defmodule Stripe.Resources.Plan do
  @moduledoc """
  Plan

  You can now model subscriptions more flexibly using the [Prices API](https://docs.stripe.com/api#prices). It replaces the Plans API and is backwards compatible to simplify your migration.

  Plans define the base price, currency, and billing cycle for recurring purchases of products.
  [Products](https://docs.stripe.com/api#products) help you track inventory or provisioning, and plans help you track pricing. Different physical goods or levels of service should be represented by products, and pricing options should be represented by plans. This approach lets you change prices without having to change your provisioning scheme.

  For example, you might have a single "gold" product that has plans for $10/month, $100/year, €9/month, and €90/year.

  Related guides: [Set up a subscription](https://docs.stripe.com/billing/subscriptions/set-up-subscription) and more about [products and prices](https://docs.stripe.com/products-prices/overview).
  """

  @typedoc """
  * `active` - Whether the plan can be used for new purchases.
  * `amount` - The unit amount in cents (or local equivalent) to be charged, represented as a whole integer if possible. Only set if `billing_scheme=per_unit`. Nullable.
  * `amount_decimal` - The unit amount in cents (or local equivalent) to be charged, represented as a decimal string with at most 12 decimal places. Only set if `billing_scheme=per_unit`. Format: decimal string. Nullable.
  * `billing_scheme` - Describes how to compute the price per period. Either `per_unit` or `tiered`. `per_unit` indicates that the fixed amount (specified in `amount`) will be charged per unit in `quantity` (for plans with `usage_type=licensed`), or per unit of total usage (for plans with `usage_type=metered`). `tiered` indicates that the unit pricing will be computed using a tiering strategy as defined using the `tiers` and `tiers_mode` attributes. Possible values: `per_unit`, `tiered`.
  * `created` - Time at which the object was created. Measured in seconds since the Unix epoch. Format: Unix timestamp.
  * `currency` - Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies). Format: ISO 4217 currency code.
  * `deleted` - Always true for a deleted object Possible values: `true`.
  * `id` - Unique identifier for the object. Max length: 5000.
  * `interval` - The frequency at which a subscription is billed. One of `day`, `week`, `month` or `year`. Possible values: `day`, `month`, `week`, `year`.
  * `interval_count` - The number of intervals (specified in the `interval` attribute) between subscription billings. For example, `interval=month` and `interval_count=3` bills every 3 months.
  * `livemode` - If the object exists in live mode, the value is `true`. Otherwise, the value is `false`, including for objects in a sandbox.
  * `metadata` - Set of [key-value pairs](https://docs.stripe.com/api/metadata) that you can attach to an object. This can be useful for storing additional information about the object in a structured format. Nullable.
  * `meter` - The meter tracking the usage of a metered price Max length: 5000. Nullable.
  * `nickname` - A brief description of the plan, hidden from customers. Max length: 5000. Nullable.
  * `object` - String representing the object's type. Objects of the same type share the same value. Possible values: `plan`.
  * `product` - The product whose pricing this plan determines. Nullable. Expandable.
  * `tiers` - Each element represents a pricing tier. This parameter requires `billing_scheme` to be set to `tiered`. See also the documentation for `billing_scheme`. Expandable.
  * `tiers_mode` - Defines if the tiering price should be `graduated` or `volume` based. In `volume`-based tiering, the maximum quantity within a period determines the per unit price. In `graduated` tiering, pricing can change as the quantity grows. Possible values: `graduated`, `volume`. Nullable.
  * `transform_usage` - Apply a transformation to the reported usage or set quantity before computing the amount billed. Cannot be combined with `tiers`. Nullable. Expandable.
  * `trial_period_days` - Default number of trial days when subscribing a customer to this plan using [`trial_from_plan=true`](https://docs.stripe.com/api#create_subscription-trial_from_plan). Nullable.
  * `usage_type` - Configures how the quantity per period should be determined. Can be either `metered` or `licensed`. `licensed` automatically bills the `quantity` set when adding it to a subscription. `metered` bills the total usage reported for the period, such as meter events sent to the [meter](https://docs.stripe.com/api/billing/meter) attached to the price. Defaults to `licensed`. Possible values: `licensed`, `metered`.
  """
  @type t :: %__MODULE__{}

  defstruct [
    :active,
    :amount,
    :amount_decimal,
    :billing_scheme,
    :created,
    :currency,
    :deleted,
    :id,
    :interval,
    :interval_count,
    :livemode,
    :metadata,
    :meter,
    :nickname,
    :object,
    :product,
    :tiers,
    :tiers_mode,
    :transform_usage,
    :trial_period_days,
    :usage_type
  ]

  def object_name, do: "plan"

  def expandable_fields, do: ["product", "tiers", "transform_usage"]

  def __nested_fields__ do
    %{
      "metadata" => :raw,
      "product" => {:resource, Stripe.Resources.Product},
      "tiers" =>
        {:list,
         %{
           fields: %{
             "flat_amount" => :scalar,
             "flat_amount_decimal" => :scalar,
             "unit_amount" => :scalar,
             "unit_amount_decimal" => :scalar,
             "up_to" => :scalar
           }
         }},
      "transform_usage" => %{fields: %{"divide_by" => :scalar, "round" => :scalar}}
    }
  end
end
