# File generated from our OpenAPI spec
defmodule Stripe.Resources.CashBalance do
  @moduledoc """
  Cash balance

  A customer's `Cash balance` represents real funds. Customers can add funds to their cash balance by sending a bank transfer. These funds can be used for payment and can eventually be paid out to your bank account.
  """

  @typedoc """
  * `available` - A hash of all cash balances available to this customer. You can't delete a customer that has a positive cash balance in any currency. You can delete it after all of its cash balances are 0. Amounts are represented in the [smallest currency unit](https://docs.stripe.com/currencies#zero-decimal). Nullable.
  * `customer` - The ID of the customer whose cash balance this object represents. Max length: 5000.
  * `customer_account` - The ID of an Account representing a customer whose cash balance this object represents. Max length: 5000. Nullable.
  * `livemode` - If the object exists in live mode, the value is `true`. Otherwise, the value is `false`, including for objects in a sandbox.
  * `object` - String representing the object's type. Objects of the same type share the same value. Possible values: `cash_balance`.
  * `settings` - Expandable.
  """
  @type t :: %__MODULE__{}

  defstruct [:available, :customer, :customer_account, :livemode, :object, :settings]

  @object_name "cash_balance"
  def object_name, do: @object_name

  def expandable_fields, do: ["settings"]

  def __nested_fields__ do
    %{
      "settings" => %{
        fields: %{
          "reconciliation_mode" => :scalar,
          "using_merchant_default" => :scalar
        }
      },
      "available" => {:map, :scalar}
    }
  end
end
