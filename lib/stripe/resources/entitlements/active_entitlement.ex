# File generated from our OpenAPI spec
defmodule Stripe.Resources.Entitlements.ActiveEntitlement do
  @moduledoc """
  Active Entitlement

  An active entitlement describes access to a feature for a customer.
  """

  @typedoc """
  * `feature` - The [Feature](https://docs.stripe.com/api/entitlements/feature) that the customer is entitled to. Expandable.
  * `id` - Unique identifier for the object. Max length: 5000.
  * `livemode` - If the object exists in live mode, the value is `true`. Otherwise, the value is `false`, including for objects in a sandbox.
  * `lookup_key` - A unique key you provide as your own system identifier. This may be up to 80 characters. Max length: 5000.
  * `object` - String representing the object's type. Objects of the same type share the same value. Possible values: `entitlements.active_entitlement`.
  """
  @type t :: %__MODULE__{}

  defstruct [:feature, :id, :livemode, :lookup_key, :object]

  @object_name "entitlements.active_entitlement"
  def object_name, do: @object_name

  def expandable_fields, do: ["feature"]
end
