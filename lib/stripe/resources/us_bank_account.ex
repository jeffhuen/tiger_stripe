# File generated from our OpenAPI spec
defmodule Stripe.Resources.UsBankAccount do
  @moduledoc """
  TreasurySharedResourceInitiatingPaymentMethodDetailsUSBankAccount
  """

  @typedoc """
  * `account_holder_type` - Account holder type: individual or company. Possible values: `company`, `individual`. Nullable.
  * `account_type` - Account type: checkings or savings. Defaults to checking if omitted. Possible values: `checking`, `savings`. Nullable.
  * `bank_name` - Bank name. Max length: 5000. Nullable.
  * `collection_method` - Mandate collection method Possible values: `paper`.
  * `fingerprint` - Uniquely identifies this particular bank account. You can use this attribute to check whether two bank accounts are the same. Max length: 5000. Nullable.
  * `last4` - The last four digits of the bank account number. Max length: 5000. Nullable.
  * `mandate` - ID of the mandate used to make this payment. Expandable.
  * `network` - The network rails used. See the [docs](https://docs.stripe.com/treasury/money-movement/timelines) to learn more about money movement timelines for each network type. Possible values: `ach`, `us_domestic_wire`.
  * `routing_number` - The routing number for the bank account. Max length: 5000. Nullable.
  """
  @type t :: %__MODULE__{}

  defstruct [
    :account_holder_type,
    :account_type,
    :bank_name,
    :collection_method,
    :fingerprint,
    :last4,
    :mandate,
    :network,
    :routing_number
  ]

  @object_name "treasury_shared_resource_initiating_payment_method_details_us_bank_account"
  def object_name, do: @object_name

  def expandable_fields, do: ["mandate"]
end
