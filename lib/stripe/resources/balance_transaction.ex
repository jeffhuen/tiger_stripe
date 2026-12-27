# File generated from our OpenAPI spec
defmodule Stripe.Resources.BalanceTransaction do
  @moduledoc """
  Balance Transaction

  Balance transactions represent funds moving through your Stripe account.
  Stripe creates them for every type of transaction that enters or leaves your Stripe account balance.

  Related guide: [Balance transaction types](https://docs.stripe.com/reports/balance-transaction-types)
  """

  @typedoc """
  * `amount` - Gross amount of this transaction (in cents (or local equivalent)). A positive value represents funds charged to another party, and a negative value represents funds sent to another party.
  * `available_on` - The date that the transaction's net funds become available in the Stripe balance. Format: Unix timestamp.
  * `balance_type` - The balance that this transaction impacts. Possible values: `issuing`, `payments`, `refund_and_dispute_prefunding`, `risk_reserved`.
  * `created` - Time at which the object was created. Measured in seconds since the Unix epoch. Format: Unix timestamp.
  * `currency` - Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies). Format: ISO 4217 currency code.
  * `description` - An arbitrary string attached to the object. Often useful for displaying to users. Max length: 5000. Nullable.
  * `exchange_rate` - The exchange rate used for this transaction, if applicable. Multiplying the source `amount` by the `exchange_rate` gives the destination `amount`, both in their currencies' smallest units. For example, `1000` EUR cents converts to `1234` USD cents at `1.234`. For a zero-decimal currency such as JPY, `1000` JPY converts to `640` USD cents (6.40 USD) at `0.64`, equivalent to `0.0064` USD per JPY. For JPY to USD, the API multiplier is 100 times the whole-unit rate because JPY amounts use yen and USD amounts use cents. Nullable.
  * `fee` - Fees (in cents (or local equivalent)) paid for this transaction. Represented as a positive integer when assessed.
  * `fee_details` - Detailed breakdown of fees (in cents (or local equivalent)) paid for this transaction. Expandable.
  * `id` - Unique identifier for the object. Max length: 5000.
  * `net` - Net impact to a Stripe balance (in cents (or local equivalent)). A positive value represents incrementing a Stripe balance, and a negative value decrementing a Stripe balance. You can calculate the net impact of a transaction on a balance by `amount` - `fee`
  * `object` - String representing the object's type. Objects of the same type share the same value. Possible values: `balance_transaction`.
  * `reporting_category` - Learn more about how [reporting categories](https://stripe.com/docs/reports/reporting-categories) can help you understand balance transactions from an accounting perspective. Max length: 5000.
  * `source` - This transaction relates to the Stripe object. Nullable. Expandable.
  * `status` - The transaction's net funds status in the Stripe balance, which are either `available` or `pending`. Max length: 5000.
  * `type` - Transaction type: `tax_fund`, `adjustment`, `advance`, `advance_funding`, `anticipation_repayment`, `application_fee`, `application_fee_refund`, `charge`, `climate_order_purchase`, `climate_order_refund`, `connect_collection_transfer`, `contribution`, `inbound_transfer`, `inbound_transfer_reversal`, `issuing_authorization_hold`, `issuing_authorization_release`, `issuing_dispute`, `issuing_dispute_provisional_credit`, `issuing_dispute_provisional_credit_reversal`, `issuing_transaction`, `obligation_outbound`, `obligation_reversal_inbound`, `payment`, `payment_failure_refund`, `payment_network_reserve_hold`, `payment_network_reserve_release`, `payment_refund`, `payment_reversal`, `payment_unreconciled`, `payout`, `payout_cancel`, `payout_failure`, `payout_minimum_balance_hold`, `payout_minimum_balance_release`, `refund`, `refund_failure`, `reserve_transaction`, `reserved_funds`, `reserve_hold`, `reserve_release`, `stripe_fee`, `stripe_fx_fee`, `stripe_balance_payment_debit`, `stripe_balance_payment_debit_reversal`, `tax_fee`, `topup`, `topup_reversal`, `transfer`, `transfer_cancel`, `transfer_failure`, `transfer_refund`, or `fee_credit_funding`. Learn more about [balance transaction types and what they represent](https://stripe.com/docs/reports/balance-transaction-types). To classify transactions for accounting purposes, consider `reporting_category` instead. Possible values: `adjustment`, `advance`, `advance_funding`, `anticipation_repayment`, `application_fee`, `application_fee_refund`, `charge`, `climate_order_purchase`, `climate_order_refund`, `connect_collection_transfer`, `contribution`, `fee_credit_funding`, `inbound_transfer`, `inbound_transfer_reversal`, `issuing_authorization_hold`, `issuing_authorization_release`, `issuing_dispute`, `issuing_dispute_provisional_credit`, `issuing_dispute_provisional_credit_reversal`, `issuing_transaction`, `obligation_outbound`, `obligation_reversal_inbound`, `payment`, `payment_failure_refund`, `payment_network_reserve_hold`, `payment_network_reserve_release`, `payment_refund`, `payment_reversal`, `payment_unreconciled`, `payout`, `payout_cancel`, `payout_failure`, `payout_minimum_balance_hold`, `payout_minimum_balance_release`, `refund`, `refund_failure`, `reserve_hold`, `reserve_release`, `reserve_transaction`, `reserved_funds`, `stripe_balance_payment_debit`, `stripe_balance_payment_debit_reversal`, `stripe_fee`, `stripe_fx_fee`, `tax_fee`, `tax_fund`, `topup`, `topup_reversal`, `transfer`, `transfer_cancel`, `transfer_failure`, `transfer_refund`.
  """
  @type t :: %__MODULE__{}

  defstruct [
    :amount,
    :available_on,
    :balance_type,
    :created,
    :currency,
    :description,
    :exchange_rate,
    :fee,
    :fee_details,
    :id,
    :net,
    :object,
    :reporting_category,
    :source,
    :status,
    :type
  ]

  def object_name, do: "balance_transaction"

  def expandable_fields, do: ["fee_details", "source"]

  def __nested_fields__ do
    %{
      "fee_details" =>
        {:list,
         %{
           fields: %{
             "amount" => :scalar,
             "application" => :scalar,
             "currency" => :scalar,
             "description" => :scalar,
             "type" => :scalar
           }
         }}
    }
  end
end
