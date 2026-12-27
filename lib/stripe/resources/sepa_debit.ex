# File generated from our OpenAPI spec
defmodule Stripe.Resources.SepaDebit do
  @moduledoc """
  SepaDebit resource.
  """

  @typedoc """
  * `bank_code` - Nullable.
  * `branch_code` - Nullable.
  * `country` - Nullable.
  * `fingerprint` - Nullable.
  * `last4` - Nullable.
  * `mandate_reference` - Nullable.
  * `mandate_url` - Nullable.
  * `reference` - The unique reference of the mandate. Max length: 5000.
  * `url` - The URL of the mandate. This URL generally contains sensitive information about the customer and should be shared with them exclusively. Max length: 5000.
  """
  @type t :: %__MODULE__{}

  defstruct [
    :bank_code,
    :branch_code,
    :country,
    :fingerprint,
    :last4,
    :mandate_reference,
    :mandate_url,
    :reference,
    :url
  ]

  @object_name "source_type_sepa_debit"
  def object_name, do: @object_name
end
