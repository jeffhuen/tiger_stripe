# File generated from our OpenAPI spec
defmodule Stripe.Resources.V2.Signals.AccountSignal do
  @moduledoc """
  Account Signal

  An automatically evaluated signal on an account. Each Account Signal object corresponds to
  exactly one signal type, indicated by type. Only the type-specific field is populated; other
  type-specific payload fields are null. If an account has multiple signals, Stripe creates
  separate account signal objects. Account signals are available through the API for 180 days after creation.
  """

  @typedoc """
  * `account_details` - The account or customer this signal is associated with.
  * `account_evaluation` - The account evaluation that produced this signal, if applicable.
  * `created` - Timestamp at which the signal was created. Format: date-time.
  * `fraudulent_merchant` - Data for the fraudulent merchant signal. Present only when type is fraudulent_merchant.
  * `fraudulent_website` - Data for the fraudulent website signal. Present only when type is fraudulent_website.
  * `id` - Unique identifier for the account signal.
  * `livemode` - Has the value `true` if the object exists in live mode or the value `false` if the object exists in test mode.
  * `object` - String representing the object's type. Objects of the same type share the same value of the object field. Possible values: `v2.signals.account_signal`.
  * `type` - The type of signal. Possible values: `fraudulent_merchant`, `fraudulent_website`, `user_account_sharing`, `user_multi_accounting`.
  * `user_account_sharing` - Data for the user account-sharing signal. Present only when type is user_account_sharing.
  * `user_multi_accounting` - Data for the user multi-accounting signal. Present only when type is user_multi_accounting.
  """
  @type t :: %__MODULE__{}

  defstruct [
    :account_details,
    :account_evaluation,
    :created,
    :fraudulent_merchant,
    :fraudulent_website,
    :id,
    :livemode,
    :object,
    :type,
    :user_account_sharing,
    :user_multi_accounting
  ]

  @object_name "v2.signals.account_signal"
  def object_name, do: @object_name

  def __nested_fields__ do
    %{
      "account_details" => %{
        fields: %{
          "account" => :scalar,
          "customer" => :scalar
        }
      },
      "fraudulent_merchant" => %{
        fields: %{
          "additional_details" => %{
            fields: %{
              "indicators" =>
                {:list,
                 %{
                   fields: %{
                     "explanation" => :scalar,
                     "impact" => :scalar,
                     "indicator" => :scalar
                   }
                 }}
            }
          },
          "probability" => :scalar,
          "risk_level" => :scalar
        }
      },
      "fraudulent_website" => %{
        fields: %{
          "additional_details" => %{
            fields: %{
              "explanation" => :scalar
            }
          },
          "risk_level" => :scalar
        }
      },
      "user_account_sharing" => %{
        fields: %{
          "risk_level" => :scalar,
          "score" => :scalar
        }
      },
      "user_multi_accounting" => %{
        fields: %{
          "risk_level" => :scalar,
          "score" => :scalar
        }
      }
    }
  end
end
