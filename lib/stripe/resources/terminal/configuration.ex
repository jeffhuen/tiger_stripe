# File generated from our OpenAPI spec
defmodule Stripe.Resources.Terminal.Configuration do
  @moduledoc """
  Configuration

  A Configurations object represents how features should be configured for terminal readers.
  For information about how to use it, see the [Terminal configurations documentation](https://docs.stripe.com/terminal/fleet/configurations-overview).
  """

  @typedoc """
  * `bbpos_wisepad3` - Expandable.
  * `bbpos_wisepos_e` - Expandable.
  * `cellular` - Expandable.
  * `deleted` - Always true for a deleted object Possible values: `true`.
  * `id` - Unique identifier for the object. Max length: 5000.
  * `is_account_default` - Whether this Configuration is the default for your account Nullable.
  * `livemode` - If the object exists in live mode, the value is `true`. Otherwise, the value is `false`, including for objects in a sandbox.
  * `name` - String indicating the name of the Configuration object, set by the user Max length: 5000. Nullable.
  * `object` - String representing the object's type. Objects of the same type share the same value. Possible values: `terminal.configuration`.
  * `offline` - Expandable.
  * `reader_security` - Expandable.
  * `reboot_window` - Expandable.
  * `stripe_s700` - Expandable.
  * `stripe_s710` - Expandable.
  * `stripe_t600` - Expandable.
  * `tipping` - Expandable.
  * `verifone_m425` - Expandable.
  * `verifone_p400` - Expandable.
  * `verifone_p630` - Expandable.
  * `verifone_ux700` - Expandable.
  * `verifone_v660p` - Expandable.
  * `wifi` - Expandable.
  """
  @type t :: %__MODULE__{}

  defstruct [
    :bbpos_wisepad3,
    :bbpos_wisepos_e,
    :cellular,
    :deleted,
    :id,
    :is_account_default,
    :livemode,
    :name,
    :object,
    :offline,
    :reader_security,
    :reboot_window,
    :stripe_s700,
    :stripe_s710,
    :stripe_t600,
    :tipping,
    :verifone_m425,
    :verifone_p400,
    :verifone_p630,
    :verifone_ux700,
    :verifone_v660p,
    :wifi
  ]

  @object_name "terminal.configuration"
  def object_name, do: @object_name

  def expandable_fields,
    do: [
      "bbpos_wisepad3",
      "bbpos_wisepos_e",
      "cellular",
      "offline",
      "reader_security",
      "reboot_window",
      "stripe_s700",
      "stripe_s710",
      "stripe_t600",
      "tipping",
      "verifone_m425",
      "verifone_p400",
      "verifone_p630",
      "verifone_ux700",
      "verifone_v660p",
      "wifi"
    ]

  def __nested_fields__ do
    %{
      "bbpos_wisepad3" => %{
        fields: %{
          "splashscreen" => {:resource, Stripe.Resources.File}
        }
      },
      "bbpos_wisepos_e" => %{
        fields: %{
          "splashscreen" => {:resource, Stripe.Resources.File}
        }
      },
      "cellular" => %{
        fields: %{
          "enabled" => :scalar
        }
      },
      "offline" => %{
        fields: %{
          "enabled" => :scalar
        }
      },
      "reader_security" => %{
        fields: %{
          "admin_menu_passcode" => :scalar
        }
      },
      "reboot_window" => %{
        fields: %{
          "end_hour" => :scalar,
          "start_hour" => :scalar
        }
      },
      "stripe_s700" => %{
        fields: %{
          "splashscreen" => {:resource, Stripe.Resources.File}
        }
      },
      "stripe_s710" => %{
        fields: %{
          "splashscreen" => {:resource, Stripe.Resources.File}
        }
      },
      "stripe_t600" => %{
        fields: %{
          "splashscreen" => {:resource, Stripe.Resources.File}
        }
      },
      "tipping" => %{
        fields: %{
          "aed" => %{
            fields: %{
              "fixed_amounts" => {:list, :scalar},
              "percentages" => {:list, :scalar},
              "smart_tip_threshold" => :scalar
            }
          },
          "aud" => %{
            fields: %{
              "fixed_amounts" => {:list, :scalar},
              "percentages" => {:list, :scalar},
              "smart_tip_threshold" => :scalar
            }
          },
          "cad" => %{
            fields: %{
              "fixed_amounts" => {:list, :scalar},
              "percentages" => {:list, :scalar},
              "smart_tip_threshold" => :scalar
            }
          },
          "chf" => %{
            fields: %{
              "fixed_amounts" => {:list, :scalar},
              "percentages" => {:list, :scalar},
              "smart_tip_threshold" => :scalar
            }
          },
          "czk" => %{
            fields: %{
              "fixed_amounts" => {:list, :scalar},
              "percentages" => {:list, :scalar},
              "smart_tip_threshold" => :scalar
            }
          },
          "dkk" => %{
            fields: %{
              "fixed_amounts" => {:list, :scalar},
              "percentages" => {:list, :scalar},
              "smart_tip_threshold" => :scalar
            }
          },
          "eur" => %{
            fields: %{
              "fixed_amounts" => {:list, :scalar},
              "percentages" => {:list, :scalar},
              "smart_tip_threshold" => :scalar
            }
          },
          "gbp" => %{
            fields: %{
              "fixed_amounts" => {:list, :scalar},
              "percentages" => {:list, :scalar},
              "smart_tip_threshold" => :scalar
            }
          },
          "gip" => %{
            fields: %{
              "fixed_amounts" => {:list, :scalar},
              "percentages" => {:list, :scalar},
              "smart_tip_threshold" => :scalar
            }
          },
          "hkd" => %{
            fields: %{
              "fixed_amounts" => {:list, :scalar},
              "percentages" => {:list, :scalar},
              "smart_tip_threshold" => :scalar
            }
          },
          "huf" => %{
            fields: %{
              "fixed_amounts" => {:list, :scalar},
              "percentages" => {:list, :scalar},
              "smart_tip_threshold" => :scalar
            }
          },
          "jpy" => %{
            fields: %{
              "fixed_amounts" => {:list, :scalar},
              "percentages" => {:list, :scalar},
              "smart_tip_threshold" => :scalar
            }
          },
          "mxn" => %{
            fields: %{
              "fixed_amounts" => {:list, :scalar},
              "percentages" => {:list, :scalar},
              "smart_tip_threshold" => :scalar
            }
          },
          "myr" => %{
            fields: %{
              "fixed_amounts" => {:list, :scalar},
              "percentages" => {:list, :scalar},
              "smart_tip_threshold" => :scalar
            }
          },
          "nok" => %{
            fields: %{
              "fixed_amounts" => {:list, :scalar},
              "percentages" => {:list, :scalar},
              "smart_tip_threshold" => :scalar
            }
          },
          "nzd" => %{
            fields: %{
              "fixed_amounts" => {:list, :scalar},
              "percentages" => {:list, :scalar},
              "smart_tip_threshold" => :scalar
            }
          },
          "pln" => %{
            fields: %{
              "fixed_amounts" => {:list, :scalar},
              "percentages" => {:list, :scalar},
              "smart_tip_threshold" => :scalar
            }
          },
          "ron" => %{
            fields: %{
              "fixed_amounts" => {:list, :scalar},
              "percentages" => {:list, :scalar},
              "smart_tip_threshold" => :scalar
            }
          },
          "sek" => %{
            fields: %{
              "fixed_amounts" => {:list, :scalar},
              "percentages" => {:list, :scalar},
              "smart_tip_threshold" => :scalar
            }
          },
          "sgd" => %{
            fields: %{
              "fixed_amounts" => {:list, :scalar},
              "percentages" => {:list, :scalar},
              "smart_tip_threshold" => :scalar
            }
          },
          "usd" => %{
            fields: %{
              "fixed_amounts" => {:list, :scalar},
              "percentages" => {:list, :scalar},
              "smart_tip_threshold" => :scalar
            }
          }
        }
      },
      "verifone_m425" => %{
        fields: %{
          "splashscreen" => {:resource, Stripe.Resources.File}
        }
      },
      "verifone_p400" => %{
        fields: %{
          "splashscreen" => {:resource, Stripe.Resources.File}
        }
      },
      "verifone_p630" => %{
        fields: %{
          "splashscreen" => {:resource, Stripe.Resources.File}
        }
      },
      "verifone_ux700" => %{
        fields: %{
          "splashscreen" => {:resource, Stripe.Resources.File}
        }
      },
      "verifone_v660p" => %{
        fields: %{
          "splashscreen" => {:resource, Stripe.Resources.File}
        }
      },
      "wifi" => %{
        fields: %{
          "enterprise_eap_peap" => %{
            fields: %{
              "ca_certificate_file" => :scalar,
              "password" => :scalar,
              "ssid" => :scalar,
              "username" => :scalar
            }
          },
          "enterprise_eap_tls" => %{
            fields: %{
              "ca_certificate_file" => :scalar,
              "client_certificate_file" => :scalar,
              "private_key_file" => :scalar,
              "private_key_file_password" => :scalar,
              "ssid" => :scalar
            }
          },
          "personal_psk" => %{
            fields: %{
              "password" => :scalar,
              "ssid" => :scalar
            }
          },
          "type" => :scalar
        }
      }
    }
  end
end
