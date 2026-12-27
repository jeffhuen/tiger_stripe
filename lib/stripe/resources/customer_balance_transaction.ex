# File generated from our OpenAPI spec
defmodule Stripe.Resources.CustomerBalanceTransaction do
  @moduledoc """
  Customer Balance Transaction

  Each customer has a [Balance](https://docs.stripe.com/api/customers/object#customer_object-balance) value,
  which denotes a debit or credit that's automatically applied to their next invoice upon finalization.
  You may modify the value directly by using the [update customer API](https://docs.stripe.com/api/customers/update),
  or by creating a Customer Balance Transaction, which increments or decrements the customer's `balance` by the specified `amount`.

  Related guide: [Customer balance](https://docs.stripe.com/billing/customer/balance)
  """

  @typedoc """
  * `amount` - The amount of the transaction. A negative value is a credit for the customer's balance, and a positive value is a debit to the customer's `balance`.
  * `checkout_session` - The ID of the checkout session (if any) that created the transaction. Nullable. Expandable.
  * `created` - Time at which the object was created. Measured in seconds since the Unix epoch. Format: Unix timestamp.
  * `credit_note` - The ID of the credit note (if any) related to the transaction. Nullable. Expandable.
  * `currency` - Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies). Format: ISO 4217 currency code.
  * `customer` - The ID of the customer the transaction belongs to. Expandable.
  * `customer_account` - The ID of an Account representing a customer that the transaction belongs to. Max length: 5000. Nullable.
  * `description` - An arbitrary string attached to the object. Often useful for displaying to users. Max length: 5000. Nullable.
  * `ending_balance` - The customer's `balance` after the transaction was applied. A negative value decreases the amount due on the customer's next invoice. A positive value increases the amount due on the customer's next invoice.
  * `id` - Unique identifier for the object. Max length: 5000.
  * `invoice` - The ID of the invoice (if any) related to the transaction. Nullable. Expandable.
  * `livemode` - If the object exists in live mode, the value is `true`. Otherwise, the value is `false`, including for objects in a sandbox.
  * `metadata` - Set of [key-value pairs](https://docs.stripe.com/api/metadata) that you can attach to an object. This can be useful for storing additional information about the object in a structured format. Nullable.
  * `object` - String representing the object's type. Objects of the same type share the same value. Possible values: `customer_balance_transaction`.
  * `type` - Transaction type: `adjustment`, `applied_to_invoice`, `credit_note`, `initial`, `invoice_overpaid`, `invoice_too_large`, `invoice_too_small`, `unspent_receiver_credit`, `unapplied_from_invoice`, `checkout_session_subscription_payment`, or `checkout_session_subscription_payment_canceled`. See the [Customer Balance page](https://docs.stripe.com/billing/customer/balance#types) to learn more about transaction types. Possible values: `adjustment`, `applied_to_invoice`, `checkout_session_subscription_payment`, `checkout_session_subscription_payment_canceled`, `credit_note`, `initial`, `invoice_overpaid`, `invoice_too_large`, `invoice_too_small`, `migration`, `unapplied_from_invoice`, `unspent_receiver_credit`.
  """
  @type t :: %__MODULE__{}

  defstruct [
    :amount,
    :checkout_session,
    :created,
    :credit_note,
    :currency,
    :customer,
    :customer_account,
    :description,
    :ending_balance,
    :id,
    :invoice,
    :livemode,
    :metadata,
    :object,
    :type
  ]

  def object_name, do: "customer_balance_transaction"

  def expandable_fields, do: ["checkout_session", "credit_note", "customer", "invoice"]

  def __nested_fields__ do
    %{
      "checkout_session" => {:resource, Stripe.Resources.Checkout.Session},
      "credit_note" => {:resource, Stripe.Resources.CreditNote},
      "customer" => {:resource, Stripe.Resources.Customer},
      "invoice" => {:resource, Stripe.Resources.Invoice},
      "metadata" => :raw
    }
  end
end
