# File generated from our OpenAPI spec
defmodule Stripe.Resources.Crypto do
  @moduledoc """
  payment_method_crypto
  """

  @typedoc """
  * `buyer_address` - The wallet address of the customer. Max length: 5000.
  * `network` - The blockchain network that the transaction was sent on. Possible values: `base`, `ethereum`, `polygon`, `solana`, `sui`, `tempo`, `tron`.
  * `token_currency` - The token currency that the transaction was sent with. Possible values: `ousd`, `phantom_cash`, `usdc`, `usdg`, `usdp`, `usdsui`, `usdt`.
  * `transaction_hash` - The blockchain transaction hash of the crypto payment. Max length: 5000.
  """
  @type t :: %__MODULE__{}

  defstruct [:buyer_address, :network, :token_currency, :transaction_hash]

  @object_name "payment_method_crypto"
  def object_name, do: @object_name
end
