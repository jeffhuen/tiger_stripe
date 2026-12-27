# File generated from our OpenAPI spec
defmodule Stripe.Resources.Tax.CalculationLineItem do
  @moduledoc """
  Tax Calculation Line Item

  A Tax Calculation Line Item represents a single item in a tax calculation.
  """

  @typedoc """
  * `amount` - The line item amount in the [smallest currency unit](https://docs.stripe.com/currencies#minor-units). If `tax_behavior=inclusive`, then this amount includes taxes. Otherwise, taxes were calculated on top of this amount.
  * `amount_tax` - The amount of tax calculated for this line item, in the [smallest currency unit](https://docs.stripe.com/currencies#minor-units).
  * `id` - Unique identifier for the object. Max length: 5000.
  * `livemode` - If the object exists in live mode, the value is `true`. Otherwise, the value is `false`, including for objects in a sandbox.
  * `metadata` - Set of [key-value pairs](https://docs.stripe.com/api/metadata) that you can attach to an object. This can be useful for storing additional information about the object in a structured format. Nullable.
  * `object` - String representing the object's type. Objects of the same type share the same value. Possible values: `tax.calculation_line_item`.
  * `performance_location` - Indicates the line item represents a performance where the venue location might determine the tax, not the customer address. Leave empty if the tax code doesn't require a tax location. If you provide this value for tax codes with an `optional` location requirement, it overrides the customer address. Max length: 5000. Nullable.
  * `product` - The ID of an existing [Product](https://docs.stripe.com/api/products/object). Max length: 5000. Nullable.
  * `quantity` - The number of units of the item being purchased. For reversals, this is the quantity reversed.
  * `reference` - A custom identifier for this line item. Max length: 5000.
  * `tax_behavior` - Specifies whether the `amount` includes taxes. If `tax_behavior=inclusive`, then the amount includes taxes. Possible values: `exclusive`, `inclusive`.
  * `tax_breakdown` - Detailed account of taxes relevant to this line item. Nullable. Expandable.
  * `tax_code` - The [tax code](https://docs.stripe.com/tax/tax-categories) ID used for this resource. Max length: 5000.
  """
  @type t :: %__MODULE__{}

  defstruct [
    :amount,
    :amount_tax,
    :id,
    :livemode,
    :metadata,
    :object,
    :performance_location,
    :product,
    :quantity,
    :reference,
    :tax_behavior,
    :tax_breakdown,
    :tax_code
  ]

  def object_name, do: "tax.calculation_line_item"

  def expandable_fields, do: ["tax_breakdown"]

  def __nested_fields__ do
    %{
      "metadata" => :raw,
      "tax_breakdown" =>
        {:list,
         %{
           fields: %{
             "amount" => :scalar,
             "jurisdiction" => %{
               fields: %{
                 "country" => :scalar,
                 "display_name" => :scalar,
                 "level" => :scalar,
                 "state" => :scalar
               }
             },
             "sourcing" => :scalar,
             "tax_rate_details" => %{
               fields: %{
                 "display_name" => :scalar,
                 "percentage_decimal" => :scalar,
                 "tax_type" => :scalar
               }
             },
             "taxability_reason" => :scalar,
             "taxable_amount" => :scalar
           }
         }}
    }
  end
end
