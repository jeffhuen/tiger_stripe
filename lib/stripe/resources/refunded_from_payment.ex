# File generated from our OpenAPI spec
defmodule Stripe.Resources.RefundedFromPayment do
  @moduledoc """
  CustomerBalanceResourceCashBalanceTransactionResourceRefundedFromPaymentTransaction
  """

  @typedoc """
  * `refund` - The [Refund](https://docs.stripe.com/api/refunds/object) that moved these funds into the customer's cash balance. Expandable.
  """
  @type t :: %__MODULE__{}

  defstruct [:refund]

  def expandable_fields, do: ["refund"]

  def __nested_fields__ do
    %{"refund" => {:resource, Stripe.Resources.Refund}}
  end
end
