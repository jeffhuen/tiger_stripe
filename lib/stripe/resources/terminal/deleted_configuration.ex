# File generated from our OpenAPI spec
defmodule Stripe.Resources.Terminal.DeletedConfiguration do
  @moduledoc """
  TerminalConfigurationDeletedConfiguration
  """

  @typedoc """
  * `deleted` - Always true for a deleted object Possible values: `true`.
  * `id` - Unique identifier for the object. Max length: 5000.
  * `object` - String representing the object's type. Objects of the same type share the same value. Possible values: `terminal.configuration`.
  """
  @type t :: %__MODULE__{}

  defstruct [:deleted, :id, :object]
end
