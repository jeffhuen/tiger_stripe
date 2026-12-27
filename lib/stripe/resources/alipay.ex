# File generated from our OpenAPI spec
defmodule Stripe.Resources.Alipay do
  @moduledoc """
  Alipay resource.
  """

  @typedoc """
  * `data_string` - Nullable.
  * `native_url` - Nullable.
  * `statement_descriptor` - Nullable.
  """
  @type t :: %__MODULE__{}

  defstruct [:data_string, :native_url, :statement_descriptor]
end
