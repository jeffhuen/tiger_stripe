# File generated from our OpenAPI spec
defmodule Stripe.Params.V2.Signals.AccountSignalListParams do
  @moduledoc "Parameters for account signal list."

  @typedoc """
  * `account_details` - The account or customer to list signals for. Exactly one of account_details.account or
  account_details.customer must be provided.
  * `created` - Filter signals by their creation timestamp before latest-per-type selection and pagination.
  * `latest_per_type` - Whether to return only the latest matching signal for each requested type. Defaults to true.
  Set to false to include matching historical signals.
  * `limit` - Maximum number of results to return per page. Defaults to 10.
  * `type` - Signal types to filter by.
  """
  @type t :: %__MODULE__{}

  defstruct [:account_details, :created, :latest_per_type, :limit, :type]
end
