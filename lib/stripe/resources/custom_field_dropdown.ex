# File generated from our OpenAPI spec
defmodule Stripe.Resources.CustomFieldDropdown do
  @moduledoc """
  PaymentPagesCheckoutSessionCustomFieldsDropdown
  """

  @typedoc """
  * `default_value` - The value that pre-fills on the payment page. Max length: 5000. Nullable.
  * `options` - The options available for the customer to select. Up to 200 options allowed. Expandable.
  * `value` - The option selected by the customer. This will be the `value` for the option. Max length: 5000. Nullable.
  """
  @type t :: %__MODULE__{}

  defstruct [:default_value, :options, :value]

  def expandable_fields, do: ["options"]

  def __nested_fields__ do
    %{"options" => {:list, {:resource, Stripe.Resources.CustomFieldDropdownOption}}}
  end
end
