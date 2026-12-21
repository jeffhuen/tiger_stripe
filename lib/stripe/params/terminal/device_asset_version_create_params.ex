# File generated from our OpenAPI spec
defmodule Stripe.Params.Terminal.DeviceAssetVersionCreateParams do
  @moduledoc "Parameters for device asset version create."

  @typedoc """
  * `app_review` - Field that contains app review related data
  * `compatible_device_types` - List of compatible device types for this object
  * `device_asset` - ID of this object's DeviceAsset Max length: 5000.
  * `expand` - Specifies which fields in the response should be expanded.
  * `file` - ID of File object used to create this object
  """
  @type t :: %__MODULE__{}

  defstruct [:app_review, :compatible_device_types, :device_asset, :expand, :file]
end
