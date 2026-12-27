# File generated from our OpenAPI spec
defmodule Stripe.Resources.AcssDebit do
  @moduledoc """
  AcssDebit resource.
  """

  @typedoc """
  * `bank_address_city` - Nullable.
  * `bank_address_line_1` - Nullable.
  * `bank_address_line_2` - Nullable.
  * `bank_address_postal_code` - Nullable.
  * `bank_name` - Nullable.
  * `category` - Nullable.
  * `country` - Nullable.
  * `default_for` - List of Stripe products where this mandate can be selected automatically.
  * `fingerprint` - Nullable.
  * `interval_description` - Description of the interval. Only required if the 'payment_schedule' parameter is 'interval' or 'combined'. Max length: 5000. Nullable.
  * `last4` - Nullable.
  * `payment_schedule` - Payment schedule for the mandate. Possible values: `combined`, `interval`, `sporadic`.
  * `routing_number` - Nullable.
  * `transaction_type` - Transaction type of the mandate. Possible values: `business`, `personal`.
  """
  @type t :: %__MODULE__{}

  defstruct [
    :bank_address_city,
    :bank_address_line_1,
    :bank_address_line_2,
    :bank_address_postal_code,
    :bank_name,
    :category,
    :country,
    :default_for,
    :fingerprint,
    :interval_description,
    :last4,
    :payment_schedule,
    :routing_number,
    :transaction_type
  ]

  @object_name "source_type_acss_debit"
  def object_name, do: @object_name
end
