# File generated from our OpenAPI spec
defmodule Stripe.Resources.KakaoPay do
  @moduledoc """
  mandate_kakao_pay
  """

  @typedoc """
  * `buyer_id` - A unique identifier for the buyer as determined by the local payment processor. Max length: 5000. Nullable.
  * `transaction_id` - The Kakao Pay transaction ID associated with this payment. Max length: 5000. Nullable.
  """
  @type t :: %__MODULE__{}

  defstruct [:buyer_id, :transaction_id]
end
