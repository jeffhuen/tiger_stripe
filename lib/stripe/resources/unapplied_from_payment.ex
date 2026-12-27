# File generated from our OpenAPI spec
defmodule Stripe.Resources.UnappliedFromPayment do
  @moduledoc """
  CustomerBalanceResourceCashBalanceTransactionResourceUnappliedFromPaymentTransaction
  """

  @typedoc """
  * `payment_intent` - The [Payment Intent](https://docs.stripe.com/api/payment_intents/object) that funds were unapplied from. Expandable.
  """
  @type t :: %__MODULE__{}

  defstruct [:payment_intent]

  def expandable_fields, do: ["payment_intent"]

  def __nested_fields__ do
    %{"payment_intent" => {:resource, Stripe.Resources.PaymentIntent}}
  end
end
