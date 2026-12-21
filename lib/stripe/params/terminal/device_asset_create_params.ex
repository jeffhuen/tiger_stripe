# File generated from our OpenAPI spec
defmodule Stripe.Params.Terminal.DeviceAssetCreateParams do
  @moduledoc "Parameters for device asset create."

  @typedoc """
  * `android_apk` - Metadata about the DeviceAsset if the type is android_apk
  * `expand` - Specifies which fields in the response should be expanded.
  * `name` - Name of this DeviceAsset Max length: 5000.
  * `type` - Type of this DeviceAsset Possible values: `android_apk`.
  """
  @type t :: %__MODULE__{}

  defstruct [:android_apk, :expand, :name, :type]
end
