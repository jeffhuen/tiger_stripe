# File generated from our OpenAPI spec
defmodule Stripe.Resources.Installments do
  @moduledoc """
  PaymentFlowsInstallmentOptions
  """

  @typedoc """
  * `enabled`
  * `plan` - Expandable.
  """
  @type t :: %__MODULE__{}

  defstruct [:enabled, :plan]

  def expandable_fields, do: ["plan"]

  def __nested_fields__ do
    %{"plan" => %{fields: %{"count" => :scalar, "interval" => :scalar, "type" => :scalar}}}
  end
end
