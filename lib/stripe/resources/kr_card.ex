# File generated from our OpenAPI spec
defmodule Stripe.Resources.KrCard do
  @moduledoc """
  mandate_kr_card
  """

  @typedoc """
  * `brand` - The local credit or debit card brand. Possible values: `bc`, `citi`, `hana`, `hyundai`, `jeju`, `jeonbuk`, `kakaobank`, `kbank`, `kdbbank`, `kookmin`, `kwangju`, `lotte`, `mg`, `nh`, `post`, `samsung`, `savingsbank`, `shinhan`, `shinhyup`, `suhyup`, `tossbank`, `woori`. Nullable.
  * `buyer_id` - A unique identifier for the buyer as determined by the local payment processor. Max length: 5000. Nullable.
  * `last4` - The last four digits of the card. This may not be present for American Express cards. Max length: 4. Nullable.
  * `transaction_id` - The Korean Card transaction ID associated with this payment. Max length: 5000. Nullable.
  """
  @type t :: %__MODULE__{}

  defstruct [:brand, :buyer_id, :last4, :transaction_id]

  @object_name "mandate_kr_card"
  def object_name, do: @object_name
end
