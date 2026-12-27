# File generated from our OpenAPI spec
defmodule Stripe.Resources.CheckoutCardRestrictions do
  @moduledoc """
  PaymentPagesPrivateCardPaymentMethodOptionsResourceRestrictions
  """

  @typedoc """
  * `brands_blocked` - The card brands to block. If a customer enters or selects a card belonging to a blocked brand, they can't complete the payment.
  * `funding_types_blocked` - Card funding types to block for this Checkout Session. Supported values are `credit`, `debit`, and `prepaid`.
  """
  @type t :: %__MODULE__{}

  defstruct [:brands_blocked, :funding_types_blocked]
end
