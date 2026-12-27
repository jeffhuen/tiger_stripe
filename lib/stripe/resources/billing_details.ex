# File generated from our OpenAPI spec
defmodule Stripe.Resources.BillingDetails do
  @moduledoc """
  TreasurySharedResourceBillingDetails
  """

  @typedoc """
  * `address` - Expandable.
  * `email` - Email address. Max length: 5000. Nullable.
  * `name` - Full name. Max length: 5000. Nullable.
  """
  @type t :: %__MODULE__{}

  defstruct [:address, :email, :name]

  def expandable_fields, do: ["address"]

  def __nested_fields__ do
    %{"address" => {:resource, Stripe.Resources.Address}}
  end
end
