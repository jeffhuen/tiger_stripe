# File generated from our OpenAPI spec
defmodule Stripe.Resources.SubscriptionItem do
  @moduledoc """
  Subscription Item

  Subscription items allow you to create customer subscriptions with more than
  one plan, making it easy to represent complex billing relationships.
  """

  @typedoc """
  * `billed_until` - The time period the subscription item has been billed for. Format: Unix timestamp.
  * `billing_thresholds` - Define thresholds at which an invoice will be sent, and the related subscription advanced to a new billing period Nullable. Expandable.
  * `created` - Time at which the object was created. Measured in seconds since the Unix epoch.
  * `current_period_end` - The end time of this subscription item's current billing period. Format: Unix timestamp.
  * `current_period_start` - The start time of this subscription item's current billing period. Format: Unix timestamp.
  * `current_trial` - The current trial that is applied to this subscription item. Nullable. Expandable.
  * `deleted` - Always true for a deleted object Possible values: `true`.
  * `discounts` - The discounts applied to the subscription item. Subscription item discounts are applied before subscription discounts. Use `expand[]=discounts` to expand each discount. Expandable.
  * `id` - Unique identifier for the object. Max length: 5000.
  * `metadata` - Set of [key-value pairs](https://docs.stripe.com/api/metadata) that you can attach to an object. This can be useful for storing additional information about the object in a structured format.
  * `object` - String representing the object's type. Objects of the same type share the same value. Possible values: `subscription_item`.
  * `plan` - Expandable.
  * `price` - Expandable.
  * `quantity` - The [quantity](https://docs.stripe.com/subscriptions/quantities) of the plan to which the customer should be subscribed.
  * `subscription` - The `subscription` this `subscription_item` belongs to. Max length: 5000.
  * `tax_rates` - The tax rates which apply to this `subscription_item`. When set, the `default_tax_rates` on the subscription do not apply to this `subscription_item`. Nullable. Expandable.
  """
  @type t :: %__MODULE__{}

  defstruct [
    :billed_until,
    :billing_thresholds,
    :created,
    :current_period_end,
    :current_period_start,
    :current_trial,
    :deleted,
    :discounts,
    :id,
    :metadata,
    :object,
    :plan,
    :price,
    :quantity,
    :subscription,
    :tax_rates
  ]

  def object_name, do: "subscription_item"

  def expandable_fields,
    do: ["billing_thresholds", "current_trial", "discounts", "plan", "price", "tax_rates"]

  def __nested_fields__ do
    %{
      "billing_thresholds" => %{fields: %{"usage_gte" => :scalar}},
      "current_trial" => %{
        fields: %{"end_date" => :scalar, "start_date" => :scalar, "trial_offer" => :scalar}
      },
      "discounts" => {:list, {:resource, Stripe.Resources.Discount}},
      "metadata" => :raw,
      "plan" => {:resource, Stripe.Resources.Plan},
      "price" => {:resource, Stripe.Resources.Price},
      "tax_rates" => {:list, {:resource, Stripe.Resources.TaxRate}}
    }
  end
end
