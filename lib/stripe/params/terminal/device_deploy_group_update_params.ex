# File generated from our OpenAPI spec
defmodule Stripe.Params.Terminal.DeviceDeployGroupUpdateParams do
  @moduledoc "Parameters for device deploy group update."

  @typedoc """
  * `compatible_device_types` - List of compatible device types for this device deploy group.
  * `expand` - Specifies which fields in the response should be expanded.
  * `name` - Name of the device deploy group. Max length: 5000.
  """
  @type t :: %__MODULE__{}

  defstruct [:compatible_device_types, :expand, :name]
end
