# File generated from our OpenAPI spec
defmodule Stripe.Resources.Climate.Product do
  @moduledoc """
  Climate product

  A Climate product represents a type of carbon removal unit available for reservation.
  You can retrieve it to see the current price and availability.
  """

  @typedoc """
  * `created` - Time at which the object was created. Measured in seconds since the Unix epoch. Format: Unix timestamp.
  * `current_prices_per_metric_ton` - Current prices for a metric ton of carbon removal in a currency's smallest unit. Expandable.
  * `delivery_year` - The year in which the carbon removal is expected to be delivered. If the year is in the past, this represents spot inventory with guaranteed delivery. Nullable.
  * `id` - Unique identifier for the object. For convenience, Climate product IDs are human-readable strings
  that start with `climsku_`. See [carbon removal inventory](https://stripe.com/docs/climate/orders/carbon-removal-inventory)
  for a list of available carbon removal products. Max length: 5000.
  * `livemode` - Has the value `true` if the object exists in live mode or the value `false` if the object exists in test mode.
  * `metric_tons_available` - The quantity of metric tons available for reservation. Format: decimal string.
  * `name` - The Climate product's name. Max length: 5000.
  * `object` - String representing the object's type. Objects of the same type share the same value. Possible values: `climate.product`.
  * `suppliers` - The carbon removal suppliers that fulfill orders for this Climate product. Expandable.
  """
  @type t :: %__MODULE__{}

  defstruct [
    :created,
    :current_prices_per_metric_ton,
    :delivery_year,
    :id,
    :livemode,
    :metric_tons_available,
    :name,
    :object,
    :suppliers
  ]

  def object_name, do: "climate.product"

  def expandable_fields, do: ["current_prices_per_metric_ton", "suppliers"]

  def __nested_fields__ do
    %{
      "current_prices_per_metric_ton" =>
        {:map,
         %{
           fields: %{
             "amount_fees" => :scalar,
             "amount_subtotal" => :scalar,
             "amount_total" => :scalar
           }
         }},
      "suppliers" => {:list, {:resource, Stripe.Resources.Climate.Supplier}}
    }
  end
end
