# File generated from our OpenAPI spec
defmodule Stripe.Params.Terminal.DeviceDeployGroupListParams do
  @moduledoc "Parameters for device deploy group list."

  @typedoc """
  * `device_type` - Device type that maps to a deploy group Possible values: `stripe_s700`, `stripe_s700_devkit`, `stripe_s710`, `stripe_s710_devkit`, `stripe_t600`, `stripe_t600_devkit`, `verifone_ux700`, `verifone_ux700_devkit`, `verifone_v660p`, `verifone_v660p_devkit`.
  * `ending_before` - A cursor for use in pagination. `ending_before` is an object ID that defines your place in the list. For instance, if you make a list request and receive 100 objects, starting with `obj_bar`, your subsequent call can include `ending_before=obj_bar` in order to fetch the previous page of the list. Max length: 5000.
  * `expand` - Specifies which fields in the response should be expanded.
  * `is_default` - Whether or not to return default device deploy groups
  * `limit` - A limit on the number of objects to be returned. Limit can range between 1 and 100, and the default is 10.
  * `starting_after` - A cursor for use in pagination. `starting_after` is an object ID that defines your place in the list. For instance, if you make a list request and receive 100 objects, ending with `obj_foo`, your subsequent call can include `starting_after=obj_foo` in order to fetch the next page of the list. Max length: 5000.
  """
  @type t :: %__MODULE__{}

  defstruct [:device_type, :ending_before, :expand, :is_default, :limit, :starting_after]
end
