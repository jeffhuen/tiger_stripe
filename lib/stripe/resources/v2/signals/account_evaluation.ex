# File generated from our OpenAPI spec
defmodule Stripe.Resources.V2.Signals.AccountEvaluation do
  @moduledoc """
  Account Evaluation

  Account Evaluation resource for the Signals API. Account evaluations are available through the API for 180 days after creation.
  """

  @typedoc """
  * `account_activity_details` - Account activity recorded alongside this evaluation, when applicable.
  * `account_details` - The account, customer, or inline account data being evaluated.
  * `created` - Timestamp at which the evaluation was created. Format: date-time.
  * `evaluated_signals` - Signal results that are available for the evaluation.
  * `id` - Unique identifier for the account evaluation.
  * `livemode` - Has the value `true` if the object exists in live mode or the value `false` if the object exists in test mode.
  * `object` - String representing the object's type. Objects of the same type share the same value of the object field. Possible values: `v2.signals.account_evaluation`.
  * `pending_signals` - List of signals still pending evaluation.
  * `requested_signals` - List of signals requested for evaluation.
  """
  @type t :: %__MODULE__{}

  defstruct [
    :account_activity_details,
    :account_details,
    :created,
    :evaluated_signals,
    :id,
    :livemode,
    :object,
    :pending_signals,
    :requested_signals
  ]

  @object_name "v2.signals.account_evaluation"
  def object_name, do: @object_name

  def __nested_fields__ do
    %{
      "account_activity_details" => %{
        fields: %{
          "account_activity" => :scalar
        }
      },
      "account_details" => %{
        fields: %{
          "account" => :scalar,
          "customer" => :scalar,
          "data" => %{
            fields: %{
              "contact_email" => :scalar,
              "defaults" => %{
                fields: %{
                  "profile" => %{
                    fields: %{
                      "business_url" => :scalar,
                      "doing_business_as" => :scalar,
                      "product_description" => :scalar
                    }
                  }
                }
              },
              "identity" => %{
                fields: %{
                  "business_details" => %{
                    fields: %{
                      "registered_name" => :scalar
                    }
                  }
                }
              }
            }
          }
        }
      },
      "evaluated_signals" => %{
        fields: %{
          "fraudulent_website" => %{
            fields: %{
              "additional_details" => %{
                fields: %{
                  "explanation" => :scalar
                }
              },
              "evaluated_at" => :scalar,
              "risk_level" => :scalar,
              "signal" => :scalar
            }
          },
          "user_account_sharing" => %{
            fields: %{
              "evaluated_at" => :scalar,
              "risk_level" => :scalar,
              "score" => :scalar,
              "signal" => :scalar
            }
          },
          "user_multi_accounting" => %{
            fields: %{
              "evaluated_at" => :scalar,
              "risk_level" => :scalar,
              "score" => :scalar,
              "signal" => :scalar
            }
          }
        }
      }
    }
  end
end
