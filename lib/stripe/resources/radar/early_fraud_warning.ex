# File generated from our OpenAPI spec
defmodule Stripe.Resources.Radar.EarlyFraudWarning do
  @moduledoc """
  Early Fraud Warning

  An early fraud warning indicates that the card issuer has notified us that a
  charge may be fraudulent.

  Related guide: [Early fraud warnings](https://docs.stripe.com/disputes/measuring#early-fraud-warnings)
  """

  @typedoc """
  * `actionable` - An EFW is actionable if it has not received a dispute and has not been fully refunded. You may wish to proactively refund a charge that receives an EFW, in order to avoid receiving a dispute later.
  * `charge` - ID of the charge this early fraud warning is for, optionally expanded. Expandable.
  * `created` - Time at which the object was created. Measured in seconds since the Unix epoch. Format: Unix timestamp.
  * `fraud_type` - The type of fraud labelled by the issuer. One of `card_never_received`, `fraudulent_card_application`, `made_with_counterfeit_card`, `made_with_lost_card`, `made_with_stolen_card`, `misc`, `unauthorized_use_of_card`. Max length: 5000.
  * `id` - Unique identifier for the object. Max length: 5000.
  * `livemode` - If the object exists in live mode, the value is `true`. Otherwise, the value is `false`, including for objects in a sandbox.
  * `object` - String representing the object's type. Objects of the same type share the same value. Possible values: `radar.early_fraud_warning`.
  * `payment_intent` - ID of the Payment Intent this early fraud warning is for, optionally expanded. Expandable.
  """
  @type t :: %__MODULE__{}

  defstruct [
    :actionable,
    :charge,
    :created,
    :fraud_type,
    :id,
    :livemode,
    :object,
    :payment_intent
  ]

  def object_name, do: "radar.early_fraud_warning"

  def expandable_fields, do: ["charge", "payment_intent"]

  def __nested_fields__ do
    %{
      "charge" => {:resource, Stripe.Resources.Charge},
      "payment_intent" => {:resource, Stripe.Resources.PaymentIntent}
    }
  end
end
