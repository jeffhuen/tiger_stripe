# File generated from our OpenAPI spec
defmodule Stripe.Params.Issuing.AuthorizationApproveParams do
  @moduledoc "Parameters for authorization approve."

  @typedoc """
  * `amount` - If the authorization's `pending_request.is_amount_controllable` property is `true`, you may provide this value to approve a lower amount than `pending_request.amount`. Must be positive (use [`decline`](https://docs.stripe.com/api/issuing/authorizations/decline) to decline an authorization request). If you provide a higher amount, Stripe approves the requested amount, except for [fuel dispenser status checks](https://docs.stripe.com/issuing/purchases/authorizations#fuel-dispenser-authorizations).
  * `expand` - Specifies which fields in the response should be expanded.
  * `metadata` - Set of [key-value pairs](https://docs.stripe.com/api/metadata) that you can attach to an object. This can be useful for storing additional information about the object in a structured format. Individual keys can be unset by posting an empty value to them. All keys can be unset by posting an empty value to `metadata`.
  """
  @type t :: %__MODULE__{}

  defstruct [:amount, :expand, :metadata]
end
