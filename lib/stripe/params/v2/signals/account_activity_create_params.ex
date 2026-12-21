# File generated from our OpenAPI spec
defmodule Stripe.Params.V2.Signals.AccountActivityCreateParams do
  @moduledoc "Parameters for account activity create."

  @typedoc """
  * `account_details` - The account, customer, or inline account data associated with the activity.
  * `account_evaluation` - The account evaluation this activity is associated with, when applicable.
  * `login_attempt` - Details for the login attempt. Provide only when type is login_attempt.
  * `login_decision` - Details for the login decision. Provide only when type is login_decision.
  * `occurred_at` - Timestamp at which the activity occurred. Defaults to the created time if not provided. Format: date-time.
  * `registration_attempt` - Details for the registration attempt. Provide only when type is registration_attempt.
  * `registration_decision` - Details for the registration decision. Provide only when type is registration_decision.
  * `type` - The type of activity. Possible values: `login_attempt`, `login_decision`, `registration_attempt`, `registration_decision`.
  """
  @type t :: %__MODULE__{}

  defstruct [
    :account_details,
    :account_evaluation,
    :login_attempt,
    :login_decision,
    :occurred_at,
    :registration_attempt,
    :registration_decision,
    :type
  ]
end
