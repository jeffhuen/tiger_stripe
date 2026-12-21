# File generated from our OpenAPI spec
defmodule Stripe.Resources.V2.Signals.AccountActivity do
  @moduledoc """
  Account Activity

  Account Activity resource for the Signals API. Account activities are available through the API for 180 days after creation.
  """

  @typedoc """
  * `account_details` - The account, customer, or inline account data associated with the activity.
  * `account_evaluation` - The account evaluation this activity is associated with, when applicable.
  * `created` - Timestamp at which the account activity was created. Format: date-time.
  * `id` - Unique identifier for the account activity.
  * `livemode` - Has the value `true` if the object exists in live mode or the value `false` if the object exists in test mode.
  * `login_attempt` - Details for the login attempt. Present only when type is login_attempt.
  * `login_decision` - Details for the login decision. Present only when type is login_decision.
  * `object` - String representing the object's type. Objects of the same type share the same value of the object field. Possible values: `v2.signals.account_activity`.
  * `occurred_at` - Timestamp at which the activity occurred. Defaults to the created time if not provided. Format: date-time.
  * `registration_attempt` - Details for the registration attempt. Present only when type is registration_attempt.
  * `registration_decision` - Details for the registration decision. Present only when type is registration_decision.
  * `type` - The type of activity. Possible values: `login_attempt`, `login_decision`, `registration_attempt`, `registration_decision`.
  """
  @type t :: %__MODULE__{}

  defstruct [
    :account_details,
    :account_evaluation,
    :created,
    :id,
    :livemode,
    :login_attempt,
    :login_decision,
    :object,
    :occurred_at,
    :registration_attempt,
    :registration_decision,
    :type
  ]

  @object_name "v2.signals.account_activity"
  def object_name, do: @object_name

  def __nested_fields__ do
    %{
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
              }
            }
          }
        }
      },
      "login_attempt" => %{
        fields: %{
          "client_details" => %{
            fields: %{
              "data" => %{
                fields: %{
                  "ip" => :scalar,
                  "referrer" => :scalar,
                  "user_agent" => :scalar
                }
              },
              "radar_session" => :scalar
            }
          }
        }
      },
      "login_decision" => %{
        fields: %{
          "status" => :scalar
        }
      },
      "registration_attempt" => %{
        fields: %{
          "client_details" => %{
            fields: %{
              "data" => %{
                fields: %{
                  "ip" => :scalar,
                  "referrer" => :scalar,
                  "user_agent" => :scalar
                }
              },
              "radar_session" => :scalar
            }
          }
        }
      },
      "registration_decision" => %{
        fields: %{
          "status" => :scalar
        }
      }
    }
  end
end
