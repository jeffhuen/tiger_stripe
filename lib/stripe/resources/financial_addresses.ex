# File generated from our OpenAPI spec
defmodule Stripe.Resources.FinancialAddresses do
  @moduledoc """
  FinancialAddressesFeaturesResource

  Settings related to Financial Addresses features on a Financial Account
  """

  @typedoc """
  * `aba` - Expandable.
  """
  @type t :: %__MODULE__{}

  defstruct [:aba]

  def expandable_fields, do: ["aba"]

  def __nested_fields__ do
    %{"aba" => {:resource, Stripe.Resources.AbaToggleSettings}}
  end
end
