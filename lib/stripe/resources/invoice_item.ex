# File generated from our OpenAPI spec
defmodule Stripe.Resources.InvoiceItem do
  @moduledoc """
  Invoice Item

  Invoice Items represent the component lines of an [invoice](https://docs.stripe.com/api/invoices). When you create an invoice item with an `invoice` field, it is attached to the specified invoice and included as [an invoice line item](https://docs.stripe.com/api/invoices/line_item) within [invoice.lines](https://docs.stripe.com/api/invoices/object#invoice_object-lines).

  Invoice Items can be created before you are ready to actually send the invoice. This can be particularly useful when combined
  with a [subscription](https://docs.stripe.com/api/subscriptions). Sometimes you want to add a charge or credit to a customer, but actually charge
  or credit the customer's card only at the end of a regular billing cycle. This is useful for combining several charges
  (to minimize per-transaction fees), or for having Stripe tabulate your usage-based billing totals.

  Related guides: [Integrate with the Invoicing API](https://docs.stripe.com/invoicing/integration), [Subscription Invoices](https://docs.stripe.com/billing/invoices/subscription#adding-upcoming-invoice-items).
  """

  @typedoc """
  * `amount` - Amount (in the `currency` specified) of the invoice item.
  * `currency` - Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies). Format: ISO 4217 currency code.
  * `customer` - The ID of the customer to bill for this invoice item. Expandable.
  * `customer_account` - The ID of the account to bill for this invoice item. Max length: 5000. Nullable.
  * `date` - Time at which the object was created. Measured in seconds since the Unix epoch. Format: Unix timestamp.
  * `deleted` - Always true for a deleted object Possible values: `true`.
  * `description` - An arbitrary string attached to the object. Often useful for displaying to users. Max length: 5000. Nullable.
  * `discountable` - If true, discounts will apply to this invoice item. Always false for prorations.
  * `discounts` - The discounts which apply to the invoice item. Item discounts are applied before invoice discounts. Use `expand[]=discounts` to expand each discount. Nullable. Expandable.
  * `frozen_fields` - Array of field names that can't be modified. Attempting to update a frozen field returns an error.
  * `id` - Unique identifier for the object. Max length: 5000.
  * `invoice` - The ID of the invoice this invoice item belongs to. Nullable. Expandable.
  * `invoicing_rules` - The rules that control when this invoice item is eligible for invoicing. All rules must be satisfied for the item to be invoiced. Expandable.
  * `livemode` - If the object exists in live mode, the value is `true`. Otherwise, the value is `false`, including for objects in a sandbox.
  * `metadata` - Set of [key-value pairs](https://docs.stripe.com/api/metadata) that you can attach to an object. This can be useful for storing additional information about the object in a structured format. Nullable.
  * `net_amount` - The amount after discounts, but before credits and taxes. This field is `null` for `discountable=true` items.
  * `object` - String representing the object's type. Objects of the same type share the same value. Possible values: `invoiceitem`.
  * `parent` - The parent that generated this invoice item. Nullable. Expandable.
  * `period` - Expandable.
  * `pricing` - The pricing information of the invoice item. Nullable. Expandable.
  * `proration` - Whether the invoice item was created automatically as a proration adjustment when the customer switched plans.
  * `proration_details` - Expandable.
  * `quantity` - Quantity of units for the invoice item in integer format, with any decimal precision truncated. For the item's full-precision decimal quantity, use `quantity_decimal`. This field will be deprecated in favor of `quantity_decimal` in a future version. If the invoice item is a proration, the quantity of the subscription that the proration was computed for.
  * `quantity_decimal` - Non-negative decimal with at most 12 decimal places. The quantity of units for the invoice item. Format: decimal string.
  * `tax_rates` - The tax rates which apply to the invoice item. When set, the `default_tax_rates` on the invoice do not apply to this invoice item. Nullable. Expandable.
  * `test_clock` - ID of the test clock this invoice item belongs to. Nullable. Expandable.
  """
  @type t :: %__MODULE__{}

  defstruct [
    :amount,
    :currency,
    :customer,
    :customer_account,
    :date,
    :deleted,
    :description,
    :discountable,
    :discounts,
    :frozen_fields,
    :id,
    :invoice,
    :invoicing_rules,
    :livemode,
    :metadata,
    :net_amount,
    :object,
    :parent,
    :period,
    :pricing,
    :proration,
    :proration_details,
    :quantity,
    :quantity_decimal,
    :tax_rates,
    :test_clock
  ]

  def object_name, do: "invoiceitem"

  def expandable_fields,
    do: [
      "customer",
      "discounts",
      "invoice",
      "invoicing_rules",
      "parent",
      "period",
      "pricing",
      "proration_details",
      "tax_rates",
      "test_clock"
    ]

  def __nested_fields__ do
    %{
      "customer" => {:resource, Stripe.Resources.Customer},
      "discounts" => {:list, {:resource, Stripe.Resources.Discount}},
      "invoice" => {:resource, Stripe.Resources.Invoice},
      "invoicing_rules" => {:list, %{fields: %{"type" => :scalar}}},
      "metadata" => :raw,
      "parent" => %{
        fields: %{
          "subscription_details" => %{
            fields: %{"subscription" => :scalar, "subscription_item" => :scalar}
          },
          "type" => :scalar
        }
      },
      "period" => %{fields: %{"end" => :scalar, "start" => :scalar}},
      "pricing" => %{
        fields: %{
          "price_details" => %{
            fields: %{"price" => {:resource, Stripe.Resources.Price}, "product" => :scalar}
          },
          "type" => :scalar,
          "unit_amount_decimal" => :scalar
        }
      },
      "proration_details" => %{
        fields: %{
          "credited_items" => %{
            fields: %{
              "invoice_item" => :scalar,
              "invoice_line_item_details" => %{
                fields: %{"invoice" => :scalar, "invoice_line_items" => :scalar}
              },
              "type" => :scalar
            }
          },
          "discount_amounts" =>
            {:list,
             %{
               fields: %{
                 "amount" => :scalar,
                 "discount" => {:resource, Stripe.Resources.Discount}
               }
             }}
        }
      },
      "tax_rates" => {:list, {:resource, Stripe.Resources.TaxRate}},
      "test_clock" => {:resource, Stripe.Resources.TestHelpers.TestClock}
    }
  end
end
