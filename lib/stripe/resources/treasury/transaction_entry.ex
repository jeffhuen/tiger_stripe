# File generated from our OpenAPI spec
defmodule Stripe.Resources.Treasury.TransactionEntry do
  @moduledoc """
  TransactionEntry

  Legacy TransactionEntries are part of the v1 version of Treasury for platforms and do not support many of the features introduced in [Treasury for platforms v2](https://docs.stripe.com/treasury/connect). Use [Transaction Entries](https://docs.stripe.com/api/v2/money-management/transaction-entries) instead of building a new v1 integration.

  TransactionEntries represent individual units of money movements within a single [Transaction](https://docs.stripe.com/api#transactions).
  """

  @typedoc """
  * `balance_impact` - Expandable.
  * `created` - Time at which the object was created. Measured in seconds since the Unix epoch. Format: Unix timestamp.
  * `currency` - Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies). Format: ISO 4217 currency code.
  * `effective_at` - When the TransactionEntry will impact the FinancialAccount's balance. Format: Unix timestamp.
  * `financial_account` - The FinancialAccount associated with this object. Max length: 5000.
  * `flow` - Token of the flow associated with the TransactionEntry. Max length: 5000. Nullable.
  * `flow_details` - Details of the flow associated with the TransactionEntry. Nullable. Expandable.
  * `flow_type` - Type of the flow associated with the TransactionEntry. Possible values: `credit_reversal`, `debit_reversal`, `inbound_transfer`, `issuing_authorization`, `other`, `outbound_payment`, `outbound_transfer`, `received_credit`, `received_debit`.
  * `id` - Unique identifier for the object. Max length: 5000.
  * `livemode` - If the object exists in live mode, the value is `true`. Otherwise, the value is `false`, including for objects in a sandbox.
  * `object` - String representing the object's type. Objects of the same type share the same value. Possible values: `treasury.transaction_entry`.
  * `transaction` - The Transaction associated with this object. Expandable.
  * `type` - The specific money movement that generated the TransactionEntry. Possible values: `credit_reversal`, `credit_reversal_posting`, `debit_reversal`, `inbound_transfer`, `inbound_transfer_return`, `issuing_authorization_hold`, `issuing_authorization_release`, `other`, `outbound_payment`, `outbound_payment_cancellation`, `outbound_payment_failure`, `outbound_payment_posting`, `outbound_payment_return`, `outbound_transfer`, `outbound_transfer_cancellation`, `outbound_transfer_failure`, `outbound_transfer_posting`, `outbound_transfer_return`, `received_credit`, `received_debit`.
  """
  @type t :: %__MODULE__{}

  defstruct [
    :balance_impact,
    :created,
    :currency,
    :effective_at,
    :financial_account,
    :flow,
    :flow_details,
    :flow_type,
    :id,
    :livemode,
    :object,
    :transaction,
    :type
  ]

  def object_name, do: "treasury.transaction_entry"

  def expandable_fields, do: ["balance_impact", "flow_details", "transaction"]

  def __nested_fields__ do
    %{
      "balance_impact" => %{
        fields: %{"cash" => :scalar, "inbound_pending" => :scalar, "outbound_pending" => :scalar}
      },
      "flow_details" => %{
        fields: %{
          "credit_reversal" => {:resource, Stripe.Resources.Treasury.CreditReversal},
          "debit_reversal" => {:resource, Stripe.Resources.Treasury.DebitReversal},
          "inbound_transfer" => {:resource, Stripe.Resources.Treasury.InboundTransfer},
          "issuing_authorization" => {:resource, Stripe.Resources.Issuing.Authorization},
          "outbound_payment" => {:resource, Stripe.Resources.Treasury.OutboundPayment},
          "outbound_transfer" => {:resource, Stripe.Resources.Treasury.OutboundTransfer},
          "received_credit" => {:resource, Stripe.Resources.Treasury.ReceivedCredit},
          "received_debit" => {:resource, Stripe.Resources.Treasury.ReceivedDebit},
          "type" => :scalar
        }
      },
      "transaction" => {:resource, Stripe.Resources.Treasury.Transaction}
    }
  end
end
