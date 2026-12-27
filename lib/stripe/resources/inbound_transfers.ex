# File generated from our OpenAPI spec
defmodule Stripe.Resources.InboundTransfers do
  @moduledoc """
  InboundTransfer

  InboundTransfers contains inbound transfers features for a FinancialAccount.
  """

  @typedoc """
  * `ach` - Expandable.
  """
  @type t :: %__MODULE__{}

  defstruct [:ach]

  def expandable_fields, do: ["ach"]

  def __nested_fields__ do
    %{"ach" => {:resource, Stripe.Resources.InboundAchToggleSettings}}
  end
end
