# File generated from our OpenAPI spec
defmodule Stripe.Resources.SetupIntent do
  @moduledoc """
  SetupIntent

  A SetupIntent guides you through the process of setting up and saving a customer's payment credentials for future payments.
  For example, you can use a SetupIntent to set up and save your customer's card without immediately collecting a payment.
  Later, you can use [PaymentIntents](https://docs.stripe.com/api#payment_intents) to drive the payment flow.

  Create a SetupIntent when you're ready to collect your customer's payment credentials.
  Don't maintain long-lived, unconfirmed SetupIntents because they might not be valid.
  The SetupIntent transitions through multiple [statuses](https://docs.stripe.com/payments/paymentintents/lifecycle#lifecycle) as it guides
  you through the setup process.

  Successful SetupIntents result in payment credentials that are optimized for future payments.
  For example, cardholders in [certain regions](https://stripe.com/guides/strong-customer-authentication) might need to be run through
  [Strong Customer Authentication](https://docs.stripe.com/strong-customer-authentication) during payment method collection
  to streamline later [off-session payments](https://docs.stripe.com/payments/setup-intents).
  If you use the SetupIntent with a [Customer](https://docs.stripe.com/api#setup_intent_object-customer),
  it automatically attaches the resulting payment method to that Customer after successful setup.
  We recommend using SetupIntents or [setup_future_usage](https://docs.stripe.com/api#payment_intent_object-setup_future_usage) on
  PaymentIntents to save payment methods to prevent saving invalid or unoptimized payment methods.

  By using SetupIntents, you can reduce friction for your customers, even as regulations change over time.

  Related guide: [Setup Intents API](https://docs.stripe.com/payments/setup-intents)
  """

  @typedoc """
  * `allowed_payment_method_types` - The list of payment method types to allow for this SetupIntent. Stripe will only use methods in this list when determining the payment methods to offer. Nullable.
  * `application` - ID of the Connect application that created the SetupIntent. Nullable. Expandable.
  * `attach_to_self` - If present, the SetupIntent's payment method will be attached to the in-context Stripe Account.

  It can only be used for this Stripe Account’s own money movement flows like InboundTransfer and OutboundTransfers. It cannot be set to true when setting up a PaymentMethod for a Customer, and defaults to false when attaching a PaymentMethod to a Customer.
  * `automatic_payment_methods` - Settings for dynamic payment methods compatible with this Setup Intent Nullable. Expandable.
  * `cancellation_reason` - Reason for cancellation of this SetupIntent, one of `abandoned`, `requested_by_customer`, or `duplicate`. Possible values: `abandoned`, `duplicate`, `requested_by_customer`. Nullable.
  * `client_secret` - The client secret of this SetupIntent. Used for client-side retrieval using a publishable key.

  The client secret can be used to complete payment setup from your frontend. It should not be stored, logged, or exposed to anyone other than the customer. Make sure that you have TLS enabled on any page that includes the client secret. Max length: 5000. Nullable.
  * `created` - Time at which the object was created. Measured in seconds since the Unix epoch. Format: Unix timestamp.
  * `customer` - ID of the Customer this SetupIntent belongs to, if one exists.

  If present, the SetupIntent's payment method will be attached to the Customer on successful setup. Payment methods attached to other Customers cannot be used with this SetupIntent. Nullable. Expandable.
  * `customer_account` - ID of the Account this SetupIntent belongs to, if one exists.

  If present, the SetupIntent's payment method will be attached to the Account on successful setup. Payment methods attached to other Accounts cannot be used with this SetupIntent. Max length: 5000. Nullable.
  * `description` - An arbitrary string attached to the object. Often useful for displaying to users. Max length: 5000. Nullable.
  * `excluded_payment_method_types` - Payment method types that are excluded from this SetupIntent. Nullable.
  * `flow_directions` - Indicates the directions of money movement for which this payment method is intended to be used.

  Include `inbound` if you intend to use the payment method as the origin to pull funds from. Include `outbound` if you intend to use the payment method as the destination to send funds to. You can include both if you intend to use the payment method for both purposes. Nullable.
  * `id` - Unique identifier for the object. Max length: 5000.
  * `last_setup_error` - The error encountered in the previous SetupIntent confirmation. Nullable. Expandable.
  * `latest_attempt` - The most recent SetupAttempt for this SetupIntent. Nullable. Expandable.
  * `livemode` - If the object exists in live mode, the value is `true`. Otherwise, the value is `false`, including for objects in a sandbox.
  * `managed_payments` - Nullable. Expandable.
  * `mandate` - ID of the multi use Mandate generated by the SetupIntent. Nullable. Expandable.
  * `metadata` - Set of [key-value pairs](https://docs.stripe.com/api/metadata) that you can attach to an object. This can be useful for storing additional information about the object in a structured format. Nullable.
  * `next_action` - If present, this property tells you what actions you need to take in order for your customer to continue payment setup. Nullable. Expandable.
  * `object` - String representing the object's type. Objects of the same type share the same value. Possible values: `setup_intent`.
  * `on_behalf_of` - The account (if any) for which the setup is intended. Nullable. Expandable.
  * `payment_method` - ID of the payment method used with this SetupIntent. If the payment method is `card_present` and isn't a digital wallet, then the [generated_card](https://docs.stripe.com/api/setup_attempts/object#setup_attempt_object-payment_method_details-card_present-generated_card) associated with the `latest_attempt` is attached to the Customer instead. Nullable. Expandable.
  * `payment_method_configuration_details` - Information about the [payment method configuration](https://docs.stripe.com/api/payment_method_configurations) used for this Setup Intent. Nullable. Expandable.
  * `payment_method_options` - Payment method-specific configuration for this SetupIntent. Nullable. Expandable.
  * `payment_method_types` - The list of payment method types (e.g. card) that this SetupIntent is allowed to set up. A list of valid payment method types can be found [here](https://docs.stripe.com/api/payment_methods/object#payment_method_object-type).
  * `single_use_mandate` - ID of the single_use Mandate generated by the SetupIntent. Nullable. Expandable.
  * `status` - [Status](https://docs.stripe.com/payments/paymentintents/lifecycle#lifecycle) of this SetupIntent, one of `requires_payment_method`, `requires_confirmation`, `requires_action`, `processing`, `canceled`, or `succeeded`. Possible values: `canceled`, `processing`, `requires_action`, `requires_confirmation`, `requires_payment_method`, `succeeded`.
  * `usage` - Indicates how the payment method is intended to be used in the future.

  Use `on_session` if you intend to only reuse the payment method when the customer is in your checkout flow. Use `off_session` if your customer may or may not be in your checkout flow. If not provided, this value defaults to `off_session`. Max length: 5000.
  """
  @type t :: %__MODULE__{}

  defstruct [
    :allowed_payment_method_types,
    :application,
    :attach_to_self,
    :automatic_payment_methods,
    :cancellation_reason,
    :client_secret,
    :created,
    :customer,
    :customer_account,
    :description,
    :excluded_payment_method_types,
    :flow_directions,
    :id,
    :last_setup_error,
    :latest_attempt,
    :livemode,
    :managed_payments,
    :mandate,
    :metadata,
    :next_action,
    :object,
    :on_behalf_of,
    :payment_method,
    :payment_method_configuration_details,
    :payment_method_options,
    :payment_method_types,
    :single_use_mandate,
    :status,
    :usage
  ]

  @object_name "setup_intent"
  def object_name, do: @object_name

  def expandable_fields,
    do: [
      "application",
      "automatic_payment_methods",
      "customer",
      "last_setup_error",
      "latest_attempt",
      "managed_payments",
      "mandate",
      "next_action",
      "on_behalf_of",
      "payment_method",
      "payment_method_configuration_details",
      "payment_method_options",
      "single_use_mandate"
    ]

  def __nested_fields__ do
    %{
      "automatic_payment_methods" => %{
        fields: %{
          "allow_redirects" => :scalar,
          "enabled" => :scalar
        }
      },
      "managed_payments" => %{
        fields: %{
          "enabled" => :scalar
        }
      },
      "next_action" => %{
        fields: %{
          "blik_authorize" => {:resource, Stripe.Resources.BlikAuthorize},
          "cashapp_handle_redirect_or_display_qr_code" =>
            {:resource, Stripe.Resources.CashappHandleRedirectOrDisplayQrCode},
          "pix_display_qr_code" => {:resource, Stripe.Resources.SetupIntentPixDisplayQrCode},
          "redirect_to_url" => {:resource, Stripe.Resources.NextActionRedirectToUrl},
          "type" => :scalar,
          "upi_handle_redirect_or_display_qr_code" =>
            {:resource, Stripe.Resources.UPIHandleRedirectOrDisplayQrCode},
          "use_stripe_sdk" => {:map, :scalar},
          "verify_with_microdeposits" => %{
            fields: %{
              "arrival_date" => :scalar,
              "hosted_verification_url" => :scalar,
              "microdeposit_type" => :scalar
            }
          }
        }
      },
      "payment_method_configuration_details" => %{
        fields: %{
          "id" => :scalar,
          "parent" => :scalar
        }
      },
      "payment_method_options" => %{
        fields: %{
          "acss_debit" => %{
            fields: %{
              "currency" => :scalar,
              "mandate_options" => %{
                fields: %{
                  "custom_mandate_url" => :scalar,
                  "default_for" => {:list, :scalar},
                  "interval_description" => :scalar,
                  "payment_schedule" => :scalar,
                  "transaction_type" => :scalar
                }
              },
              "verification_method" => :scalar
            }
          },
          "amazon_pay" => :scalar,
          "bacs_debit" => %{
            fields: %{
              "mandate_options" => {:resource, Stripe.Resources.BacsDebitMandateOptions}
            }
          },
          "bizum" => :scalar,
          "blik" => %{
            fields: %{
              "mandate_options" => %{
                fields: %{
                  "expires_at" => :scalar,
                  "type" => :scalar
                }
              }
            }
          },
          "card" => %{
            fields: %{
              "mandate_options" => {:resource, Stripe.Resources.MandateOptions},
              "network" => :scalar,
              "request_three_d_secure" => :scalar,
              "setup_credential_usage" => :scalar
            }
          },
          "card_present" => :scalar,
          "klarna" => %{
            fields: %{
              "currency" => :scalar,
              "preferred_locale" => :scalar
            }
          },
          "link" => %{
            fields: %{
              "persistent_token" => :scalar
            }
          },
          "paypal" => %{
            fields: %{
              "billing_agreement_id" => :scalar
            }
          },
          "payto" => %{
            fields: %{
              "mandate_options" => %{
                fields: %{
                  "amount" => :scalar,
                  "amount_type" => :scalar,
                  "end_date" => :scalar,
                  "payment_schedule" => :scalar,
                  "payments_per_period" => :scalar,
                  "purpose" => :scalar,
                  "start_date" => :scalar
                }
              }
            }
          },
          "pix" => %{
            fields: %{
              "mandate_options" => %{
                fields: %{
                  "amount" => :scalar,
                  "amount_includes_iof" => :scalar,
                  "amount_type" => :scalar,
                  "currency" => :scalar,
                  "end_date" => :scalar,
                  "payment_schedule" => :scalar,
                  "reference" => :scalar,
                  "start_date" => :scalar
                }
              }
            }
          },
          "sepa_debit" => %{
            fields: %{
              "mandate_options" => {:resource, Stripe.Resources.SepaDebitMandateOptions}
            }
          },
          "upi" => %{
            fields: %{
              "mandate_options" => %{
                fields: %{
                  "amount" => :scalar,
                  "amount_type" => :scalar,
                  "description" => :scalar,
                  "end_date" => :scalar
                }
              }
            }
          },
          "us_bank_account" => %{
            fields: %{
              "financial_connections" => %{
                fields: %{
                  "filters" => %{
                    fields: %{
                      "account_subcategories" => {:list, :scalar}
                    }
                  },
                  "permissions" => {:list, :scalar},
                  "prefetch" => {:list, :scalar},
                  "return_url" => :scalar
                }
              },
              "mandate_options" => %{
                fields: %{
                  "collection_method" => :scalar
                }
              },
              "verification_method" => :scalar
            }
          }
        }
      },
      "last_setup_error" => {:resource, Stripe.Resources.StripeError},
      "metadata" => {:map, :scalar}
    }
  end
end
