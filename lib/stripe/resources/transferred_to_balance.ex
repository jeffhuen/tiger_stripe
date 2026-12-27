# File generated from our OpenAPI spec
defmodule Stripe.Resources.TransferredToBalance do
  @moduledoc """
  CustomerBalanceResourceCashBalanceTransactionResourceTransferredToBalance
  """

  @typedoc """
  * `balance_transaction` - The [Balance Transaction](https://docs.stripe.com/api/balance_transactions/object) that corresponds to funds transferred to your Stripe balance. Expandable.
  """
  @type t :: %__MODULE__{}

  defstruct [:balance_transaction]

  def expandable_fields, do: ["balance_transaction"]

  def __nested_fields__ do
    %{"balance_transaction" => {:resource, Stripe.Resources.BalanceTransaction}}
  end
end
