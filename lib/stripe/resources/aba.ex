# File generated from our OpenAPI spec
defmodule Stripe.Resources.Aba do
  @moduledoc """
  ABARecord

  ABA Records contain U.S. bank account details per the ABA format.
  """

  @typedoc """
  * `account_holder_address` - Expandable.
  * `account_holder_name` - The account holder name Max length: 5000.
  * `account_number` - The ABA account number Max length: 5000. Nullable.
  * `account_number_last4` - The last four characters of the account number. Max length: 5000.
  * `account_type` - The account type Max length: 5000.
  * `bank_address` - Expandable.
  * `bank_name` - The bank name Max length: 5000.
  * `routing_number` - The ABA routing number Max length: 5000.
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

  def expandable_fields, do: ["account_holder_address", "bank_address"]

  def __nested_fields__ do
    %{
      "account_holder_address" => {:resource, Stripe.Resources.Address},
      "bank_address" => {:resource, Stripe.Resources.Address}
    }
  end
end
