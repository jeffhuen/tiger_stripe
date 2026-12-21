# File generated from our OpenAPI spec
defmodule Stripe.Params.Terminal.DeviceDeployGroupCreateParams do
  @moduledoc "Parameters for device deploy group create."

  @typedoc """
  * `compatible_device_types` - List of compatible device types for this device deploy group.
  * `expand` - Specifies which fields in the response should be expanded.
  * `is_default` - Whether or not this is the default device deploy group.
  * `name` - Name of the device deploy group. Max length: 5000.
  """
  @type t :: %__MODULE__{}

  defstruct [:compatible_device_types, :expand, :is_default, :name]
end
