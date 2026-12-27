# File generated from our OpenAPI spec
defmodule Stripe.Resources.OutboundTransfers do
  @moduledoc """
  OutboundTransfer

  OutboundTransfers contains outbound transfers features for a FinancialAccount.
  """

  @typedoc """
  * `ach` - Expandable.
  * `us_domestic_wire` - Expandable.
  """
  @type t :: %__MODULE__{}

  defstruct [:ach, :us_domestic_wire]

  def expandable_fields, do: ["ach", "us_domestic_wire"]

  def __nested_fields__ do
    %{
      "ach" => {:resource, Stripe.Resources.OutboundAchToggleSettings},
      "us_domestic_wire" => {:resource, Stripe.Resources.ToggleSettings}
    }
  end
end
