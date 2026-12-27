# File generated from our OpenAPI spec
defmodule Stripe.Resources.AuBecsDebit do
  @moduledoc """
  setup_attempt_payment_method_details_au_becs_debit
  """

  @typedoc """
  * `bsb_number` - Nullable.
  * `fingerprint` - Nullable.
  * `last4` - Nullable.
  """
  @type t :: %__MODULE__{}

  defstruct [:bsb_number, :fingerprint, :last4]

  @object_name "setup_attempt_payment_method_details_au_becs_debit"
  def object_name, do: @object_name
end
