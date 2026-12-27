# File generated from our OpenAPI spec
defmodule Stripe.Resources.ConnectCollectionTransfer do
  @moduledoc """
  ConnectCollectionTransfer
  """

  @typedoc """
  * `amount` - Amount transferred, in cents (or local equivalent).
  * `currency` - Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies). Format: ISO 4217 currency code.
  * `destination` - ID of the account that funds are being collected for. Expandable.
  * `id` - Unique identifier for the object. Max length: 5000.
  * `livemode` - If the object exists in live mode, the value is `true`. Otherwise, the value is `false`, including for objects in a sandbox.
  * `object` - String representing the object's type. Objects of the same type share the same value. Possible values: `connect_collection_transfer`.
  """
  @type t :: %__MODULE__{}

  defstruct [:amount, :currency, :destination, :id, :livemode, :object]

  def object_name, do: "connect_collection_transfer"

  def expandable_fields, do: ["destination"]

  def __nested_fields__ do
    %{"destination" => {:resource, Stripe.Resources.Account}}
  end
end
