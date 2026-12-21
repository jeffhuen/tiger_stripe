# File generated from our OpenAPI spec
defmodule Stripe.Resources.Terminal.DeviceAssetVersion do
  @moduledoc """
  DeviceAssetVersion

  A DeviceAssetVersion defines a unique version of a DeviceAsset.
  """

  @typedoc """
  * `android_apk` - Expandable.
  * `compatible_device_types` - List of compatible device types for this object
  * `created` - Time at which the object was created. Measured in seconds since the Unix epoch. Format: Unix timestamp.
  * `device_asset` - ID of this object's DeviceAsset Max length: 5000.
  * `file` - ID of the File containing the APK used to create this DeviceAssetVersion. Max length: 5000.
  * `id` - Unique identifier for the object. Max length: 5000.
  * `livemode` - If the object exists in live mode, the value is `true`. Otherwise, the value is `false`, including for objects in a sandbox.
  * `object` - String representing the object's type. Objects of the same type share the same value. Possible values: `terminal.device_asset_version`.
  * `status` - The status of this device asset version. Possible values: `approved`, `archived`, `awaiting_review`, `rejected`.
  * `type` - The asset type of the File object used when creating this object Possible values: `android_apk`.
  """
  @type t :: %__MODULE__{}

  defstruct [
    :android_apk,
    :compatible_device_types,
    :created,
    :device_asset,
    :file,
    :id,
    :livemode,
    :object,
    :status,
    :type
  ]

  @object_name "terminal.device_asset_version"
  def object_name, do: @object_name

  def expandable_fields, do: ["android_apk"]

  def __nested_fields__ do
    %{
      "android_apk" => %{
        fields: %{
          "app_review" => %{
            fields: %{
              "instructions" => :scalar,
              "p2pe_compliance_status" => :scalar
            }
          },
          "version_code" => :scalar,
          "version_name" => :scalar
        }
      }
    }
  end
end
