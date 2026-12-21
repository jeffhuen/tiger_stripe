# File generated from our OpenAPI spec
defmodule Stripe.Params.Terminal.DeviceAssetVersionUpdateParams do
  @moduledoc "Parameters for device asset version update."

  @typedoc """
  * `app_review` - Field that contains app review related data
  * `expand` - Specifies which fields in the response should be expanded.
  """
  @type t :: %__MODULE__{}

  defstruct [:app_review, :expand]
end
