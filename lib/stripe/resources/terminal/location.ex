# File generated from our OpenAPI spec
defmodule Stripe.Resources.Terminal.Location do
  @moduledoc """
  Location

  A Location represents a grouping of readers.

  Related guide: [Fleet management](https://docs.stripe.com/terminal/fleet/locations)
  """

  @typedoc """
  * `address` - Expandable.
  * `address_kana` - Expandable.
  * `address_kanji` - Expandable.
  * `configuration_overrides` - The ID of a configuration that will be used to customize all readers in this location. Max length: 5000.
  * `deleted` - Always true for a deleted object Possible values: `true`.
  * `device_deploy_group_details` - A hash with key as device_type, value as ID of a device deploy group.
  * `device_deploy_groups` - An array of device deploy groups.
  * `display_name` - The display name of the location. Max length: 5000.
  * `display_name_kana` - The Kana variation of the display name of the location. Max length: 5000.
  * `display_name_kanji` - The Kanji variation of the display name of the location. Max length: 5000.
  * `id` - Unique identifier for the object. Max length: 5000.
  * `livemode` - If the object exists in live mode, the value is `true`. Otherwise, the value is `false`, including for objects in a sandbox.
  * `metadata` - Set of [key-value pairs](https://docs.stripe.com/api/metadata) that you can attach to an object. This can be useful for storing additional information about the object in a structured format.
  * `object` - String representing the object's type. Objects of the same type share the same value. Possible values: `terminal.location`.
  * `phone` - The phone number of the location. Max length: 5000.
  """
  @type t :: %__MODULE__{}

  defstruct [
    :address,
    :address_kana,
    :address_kanji,
    :configuration_overrides,
    :deleted,
    :device_deploy_group_details,
    :device_deploy_groups,
    :display_name,
    :display_name_kana,
    :display_name_kanji,
    :id,
    :livemode,
    :metadata,
    :object,
    :phone
  ]

  @object_name "terminal.location"
  def object_name, do: @object_name

  def expandable_fields, do: ["address", "address_kana", "address_kanji"]

  def __nested_fields__ do
    %{
      "address" => %{
        fields: %{
          "city" => :scalar,
          "country" => :scalar,
          "line1" => :scalar,
          "line2" => :scalar,
          "postal_code" => :scalar,
          "state" => :scalar
        }
      },
      "address_kana" => %{
        fields: %{
          "city" => :scalar,
          "country" => :scalar,
          "line1" => :scalar,
          "line2" => :scalar,
          "postal_code" => :scalar,
          "state" => :scalar,
          "town" => :scalar
        }
      },
      "address_kanji" => %{
        fields: %{
          "city" => :scalar,
          "country" => :scalar,
          "line1" => :scalar,
          "line2" => :scalar,
          "postal_code" => :scalar,
          "state" => :scalar,
          "town" => :scalar
        }
      },
      "device_deploy_group_details" => :raw,
      "metadata" => :raw
    }
  end
end
