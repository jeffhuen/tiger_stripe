# File generated from our OpenAPI spec
defmodule Stripe.Resources.PaymentMethodSettingsConfig do
  @moduledoc """
  ConnectEmbeddedPaymentMethodSettingsConfigClaim
  """

  @typedoc """
  * `enabled` - Whether the embedded component is enabled.
  * `features` - Expandable.
  """
  @type t :: %__MODULE__{}

  defstruct [:enabled, :features]

  def expandable_fields, do: ["features"]

  def __nested_fields__ do
    %{"features" => {:resource, Stripe.Resources.PaymentMethodSettingsFeatures}}
  end
end
