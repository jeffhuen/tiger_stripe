# File generated from our OpenAPI spec
defmodule Stripe.Params.V2.Core.AccountRejectParams do
  @moduledoc "Parameters for account reject."

  @typedoc """
  * `include` - Additional fields to include in the response.
  * `preserve_operations` - Operations that remain unaffected by the rejection. Repeated requests replace the previous set; omitting this field clears any preserved operations.
  * `reason` - The reason for rejecting the Account. Repeated requests replace the previously recorded reason. Possible values: `credit`, `fraud_no_intent_to_fulfill`, `fraud_other`, `fraud_payment_method_casher`, `fraud_payment_method_tester`, `other`, `terms_of_service`.
  """
  @type t :: %__MODULE__{}

  defstruct [:include, :preserve_operations, :reason]
end
