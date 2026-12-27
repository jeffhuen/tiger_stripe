# File generated from our OpenAPI spec
defmodule Stripe.Resources.Terminal.DeployPlan do
  @moduledoc """
  DeployPlan

  A DeployPlan includes deployment instructions and to-be-deployed assets for a given deploy group.
  """

  @typedoc """
  * `activated_rollout_stages` - List of activated rollout stages and device counts. For non-progressive plans, `rollout_percent` defaults to `100` and device counts default to `0`. `0` means the count is unavailable, not that no devices checked for or received updates. To see device counts by stage for your next deployment, create a new plan with progressive rollout. Expandable.
  * `created` - Time at which the object was created. Measured in seconds since the Unix epoch. Format: Unix timestamp.
  * `current_rollout_stage` - Expandable.
  * `description` - Detailed explanation about changes brought by this deploy plan Max length: 5000. Nullable.
  * `device_asset_versions_to_install` - A list of IDs of DeviceAssetVersion objects to install.
  * `device_assets_to_uninstall` - A list of IDs of DeviceAsset objects to uninstall. Any version of this asset will be uninstalled.
  * `device_deploy_group` - The ID of DeviceDeployGroup this deploy plan points to Max length: 5000.
  * `id` - Unique identifier for the object. Max length: 5000.
  * `install_deploy_statuses` - Aggregate installation status for each DeviceAssetVersion in this deploy plan. Defaults to an empty array when stats are unavailable. Expandable.
  * `livemode` - If the object exists in live mode, the value is `true`. Otherwise, the value is `false`, including for objects in a sandbox.
  * `mandatory_update_configuration` - Expandable.
  * `name` - Brief explanation about changes brought by this deploy plan Max length: 5000.
  * `object` - String representing the object's type. Objects of the same type share the same value. Possible values: `terminal.deploy_plan`.
  * `preferred_device_assets` - Expandable.
  * `rollout_percentages` - List of stages in percentages which deploy plan should follow
  * `status` - The current status of the deploy plan. Possible values: `active`, `canceled`, `completed`, `paused`, `submitted`.
  * `total_device_count` - Total device count affected by this deploy plan. Defaults to 0 when stats are unavailable.
  * `uninstall_deploy_statuses` - Aggregate uninstallation status for each DeviceAsset in this deploy plan. Defaults to an empty array when stats are unavailable. Expandable.
  """
  @type t :: %__MODULE__{}

  defstruct [
    :activated_rollout_stages,
    :created,
    :current_rollout_stage,
    :description,
    :device_asset_versions_to_install,
    :device_assets_to_uninstall,
    :device_deploy_group,
    :id,
    :install_deploy_statuses,
    :livemode,
    :mandatory_update_configuration,
    :name,
    :object,
    :preferred_device_assets,
    :rollout_percentages,
    :status,
    :total_device_count,
    :uninstall_deploy_statuses
  ]

  def object_name, do: "terminal.deploy_plan"

  def expandable_fields,
    do: [
      "activated_rollout_stages",
      "current_rollout_stage",
      "install_deploy_statuses",
      "mandatory_update_configuration",
      "preferred_device_assets",
      "uninstall_deploy_statuses"
    ]

  def __nested_fields__ do
    %{
      "activated_rollout_stages" =>
        {:list,
         %{
           fields: %{
             "completed_at" => :scalar,
             "connected_device_count" => :scalar,
             "cumulative_served_device_count" => :scalar,
             "rollout_percent" => :scalar,
             "served_device_count" => :scalar,
             "started_at" => :scalar
           }
         }},
      "current_rollout_stage" => %{
        fields: %{
          "completed_at" => :scalar,
          "connected_device_count" => :scalar,
          "cumulative_served_device_count" => :scalar,
          "rollout_percent" => :scalar,
          "served_device_count" => :scalar,
          "started_at" => :scalar
        }
      },
      "install_deploy_statuses" =>
        {:list,
         %{
           fields: %{
             "device_asset_version" => :scalar,
             "progress" => %{
               fields: %{
                 "applied" => :scalar,
                 "error" => :scalar,
                 "pending" => :scalar,
                 "served" => :scalar
               }
             }
           }
         }},
      "mandatory_update_configuration" => %{
        fields: %{
          "deferred" => %{fields: %{"mandatory_at" => :scalar}},
          "immediate" => :raw,
          "never" => :raw,
          "type" => :scalar
        }
      },
      "preferred_device_assets" => %{
        fields: %{"android_apk" => %{fields: %{"default_launch_app" => :scalar}}}
      },
      "uninstall_deploy_statuses" =>
        {:list,
         %{
           fields: %{
             "device_asset" => :scalar,
             "progress" => %{
               fields: %{
                 "applied" => :scalar,
                 "error" => :scalar,
                 "pending" => :scalar,
                 "served" => :scalar
               }
             }
           }
         }}
    }
  end
end
