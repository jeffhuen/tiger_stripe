# File generated from our OpenAPI spec
defmodule Stripe.Resources.Terminal.DeviceDeployGroup do
  @moduledoc """
  DeviceDeployGroup

  A device deploy group represents the deployable device assets for a set of readers with the same device type at a particular location.
  """

  @typedoc """
  * `compatible_device_types` - List of compatible device types for this deploy group
  * `connected_devices_last_24_hours_count` - Number of devices served assets from this device deploy group within the last 24 hours.
  * `created` - Time at which the object was created. Measured in seconds since the Unix epoch. Format: Unix timestamp.
  * `current_device_asset_versions` - A list of device asset versions currently in this device deploy group Expandable.
  * `deleted` - Always true for a deleted object Possible values: `true`.
  * `id` - Unique identifier for the object. Max length: 5000.
  * `is_default` - Whether or not this is the default device deploy group
  * `livemode` - If the object exists in live mode, the value is `true`. Otherwise, the value is `false`, including for objects in a sandbox.
  * `name` - Name of this device deploy group Max length: 5000.
  * `object` - String representing the object's type. Objects of the same type share the same value. Possible values: `terminal.device_deploy_group`.
  * `preferred_device_assets` - Expandable.
  * `total_device_count` - Number of devices assigned to this device deploy group.
  """
  @type t :: %__MODULE__{}

  defstruct [
    :compatible_device_types,
    :connected_devices_last_24_hours_count,
    :created,
    :current_device_asset_versions,
    :deleted,
    :id,
    :is_default,
    :livemode,
    :name,
    :object,
    :preferred_device_assets,
    :total_device_count
  ]

  def object_name, do: "terminal.device_deploy_group"

  def expandable_fields, do: ["current_device_asset_versions", "preferred_device_assets"]

  def __nested_fields__ do
    %{
      "current_device_asset_versions" =>
        {:list, {:resource, Stripe.Resources.Terminal.DeviceAssetVersion}},
      "preferred_device_assets" => %{
        fields: %{"android_apk" => %{fields: %{"default_launch_app" => :scalar}}}
      }
    }
  end
end
