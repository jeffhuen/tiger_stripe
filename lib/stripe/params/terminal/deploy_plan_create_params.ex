# File generated from our OpenAPI spec
defmodule Stripe.Params.Terminal.DeployPlanCreateParams do
  @moduledoc "Parameters for deploy plan create."

  @typedoc """
  * `description` - Detailed explanation about changes introduced in the deploy plan Max length: 1000.
  * `device_asset_versions_to_install` - A list of IDs of DeviceAssetVersion objects to install.
  * `device_assets_to_uninstall` - A list of IDs of DeviceAsset objects to uninstall. Any version of this asset will be uninstalled.
  * `device_deploy_group` - The ID of DeviceDeployGroup to deploy asset versions to Max length: 5000.
  * `expand` - Specifies which fields in the response should be expanded.
  * `mandatory_update_configuration` - An object representing when updates should be enforced. Set `type` to `immediate`, `deferred`, or `never`.
  * `name` - Brief explanation about changes introduced in the deploy plan Max length: 1000.
  * `preferred_device_assets` - Preferred device assets to use for the deployment
  * `rollout_percentages` - Percentages that deploy plan should go through during rollout
  """
  @type t :: %__MODULE__{}

  defstruct [
    :description,
    :device_asset_versions_to_install,
    :device_assets_to_uninstall,
    :device_deploy_group,
    :expand,
    :mandatory_update_configuration,
    :name,
    :preferred_device_assets,
    :rollout_percentages
  ]
end
