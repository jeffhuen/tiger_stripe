# File generated from our OpenAPI spec
defmodule Stripe.Params.V2.Signals.AccountEvaluationCreateParams do
  @moduledoc "Parameters for account evaluation create."

  @typedoc """
  * `account_activity_details` - Account activity to record alongside this evaluation.
  * `account_details` - The account, customer, or inline account data to evaluate.
  * `requested_signals` - List of signals to evaluate.
  """
  @type t :: %__MODULE__{}

  defstruct [:account_activity_details, :account_details, :requested_signals]
end
