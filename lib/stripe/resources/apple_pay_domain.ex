# File generated from our OpenAPI spec
defmodule Stripe.Resources.ApplePayDomain do
  @moduledoc """
  ApplePayDomain
  """

  @typedoc """
  * `created` - Time at which the object was created. Measured in seconds since the Unix epoch. Format: Unix timestamp.
  * `deleted` - Always true for a deleted object Possible values: `true`.
  * `domain_name` - Max length: 5000.
  * `id` - Unique identifier for the object. Max length: 5000.
  * `livemode` - If the object exists in live mode, the value is `true`. Otherwise, the value is `false`, including for objects in a sandbox.
  * `object` - String representing the object's type. Objects of the same type share the same value. Possible values: `apple_pay_domain`.
  """
  @type t :: %__MODULE__{}

  defstruct [:created, :deleted, :domain_name, :id, :livemode, :object]

  @object_name "apple_pay_domain"
  def object_name, do: @object_name
end
