# File generated from our OpenAPI spec
defmodule Stripe.Params.Terminal.DeployPlanAdvanceParams do
  @moduledoc "Parameters for deploy plan advance."

  @typedoc """
  * `expand` - Specifies which fields in the response should be expanded.
  * `target_rollout_percentage` - Rollout percentage to which the deploy plan should advance.
  """
  @type t :: %__MODULE__{}

  defstruct [:expand, :target_rollout_percentage]
end
