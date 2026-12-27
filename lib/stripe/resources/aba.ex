# File generated from our OpenAPI spec
defmodule Stripe.Resources.Aba do
  @moduledoc """
  ABARecord

  ABA Records contain U.S. bank account details per the ABA format.
  """

  @typedoc """
  * `account_holder_address` - Expandable.
  * `account_holder_name` - The name of the person or business that owns the bank account. Max length: 5000.
  * `account_number` - The account number. If your request doesn't have permission to read full FinancialAccount credentials, we will redact the account number on read requests. Max length: 5000. Nullable.
  * `account_number_last4` - The last four characters of the account number. Max length: 5000.
  * `account_type` - The account type Max length: 5000.
  * `bank_address` - Expandable.
  * `bank_name` - Name of the bank. Max length: 5000.
  * `routing_number` - The routing number for the account. If your request doesn't have permission to read full FinancialAccount credentials, we will redact the routing number on read requests. Max length: 5000.
  """
  @type t :: %__MODULE__{}

  defstruct [
    :account_holder_address,
    :account_holder_name,
    :account_number,
    :account_number_last4,
    :account_type,
    :bank_address,
    :bank_name,
    :routing_number
  ]

  @object_name "treasury_financial_accounts_resource_aba_record"
  def object_name, do: @object_name

  def expandable_fields, do: ["account_holder_address", "bank_address"]

  def __nested_fields__ do
    %{
      "account_holder_address" => {:resource, Stripe.Resources.Address},
      "bank_address" => {:resource, Stripe.Resources.Address}
    }
  end
end
