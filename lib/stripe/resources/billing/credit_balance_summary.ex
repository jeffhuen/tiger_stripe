# File generated from our OpenAPI spec
defmodule Stripe.Resources.Billing.CreditBalanceSummary do
  @moduledoc """
  Credit Balance Summary

  Indicates the billing credit balance for billing credits granted to a customer.
  """

  @typedoc """
  * `balances` - The billing credit balances. One entry per credit grant currency. If a customer only has credit grants in a single currency, then this will have a single balance entry. Expandable.
  * `customer` - The customer the balance is for. Expandable.
  * `customer_account` - The account the balance is for. Max length: 5000. Nullable.
  * `livemode` - If the object exists in live mode, the value is `true`. Otherwise, the value is `false`, including for objects in a sandbox.
  * `object` - String representing the object's type. Objects of the same type share the same value. Possible values: `billing.credit_balance_summary`.
  """
  @type t :: %__MODULE__{}

  defstruct [:balances, :customer, :customer_account, :livemode, :object]

  def object_name, do: "billing.credit_balance_summary"

  def expandable_fields, do: ["balances", "customer"]

  def __nested_fields__ do
    %{
      "balances" => {:list, {:resource, Stripe.Resources.Billing.CreditBalance}},
      "customer" => {:resource, Stripe.Resources.Customer}
    }
  end
end
