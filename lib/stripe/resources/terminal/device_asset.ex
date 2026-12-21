# File generated from our OpenAPI spec
defmodule Stripe.Resources.Terminal.DeviceAsset do
  @moduledoc """
  DeviceAsset

  A DeviceAsset includes metadata to define an asset class for a device.
  """

  @typedoc """
  * `android_apk` - Expandable.
  * `created` - Time at which the object was created. Measured in seconds since the Unix epoch. Format: Unix timestamp.
  * `id` - Unique identifier for the object. Max length: 5000.
  * `livemode` - If the object exists in live mode, the value is `true`. Otherwise, the value is `false`, including for objects in a sandbox.
  * `name` - Name of this device asset Max length: 5000.
  * `object` - String representing the object's type. Objects of the same type share the same value. Possible values: `terminal.device_asset`.
  * `status` - Status of this device asset Possible values: `active`, `archived`.
  * `type` - Type of this device asset Possible values: `android_apk`.
  """
  @type t :: %__MODULE__{}

  defstruct [:android_apk, :created, :id, :livemode, :name, :object, :status, :type]

  @object_name "terminal.device_asset"
  def object_name, do: @object_name

  def expandable_fields, do: ["android_apk"]

  def __nested_fields__ do
    %{
      "android_apk" => %{
        fields: %{
          "package_name" => :scalar
        }
      }
    }
  end
end
