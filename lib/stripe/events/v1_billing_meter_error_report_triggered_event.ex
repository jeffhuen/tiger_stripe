# File generated from our OpenAPI spec
defmodule Stripe.Events.V1BillingMeterErrorReportTriggeredEvent do
  @moduledoc """
  Occurs when a Meter has invalid async usage events.
  """

  @typedoc """
  * `identifier` - The request idempotency key.
  """
  @type data_reason_error_types_sample_errors_request :: %{
          optional(:identifier) => term() | nil,
          optional(String.t()) => term()
        }

  @typedoc """
  * `error_message` - The error message.
  * `request` - The request causes the error.
  """
  @type data_reason_error_types_sample_errors :: %{
          optional(:error_message) => term() | nil,
          optional(:request) => data_reason_error_types_sample_errors_request() | nil,
          optional(String.t()) => term()
        }

  @typedoc """
  * `code` - Open Enum. Possible values: `archived_meter`, `meter_event_customer_not_found`, `meter_event_dimension_count_too_high`, `meter_event_invalid_value`, `meter_event_no_customer_defined`, `meter_event_value_too_many_digits`, `missing_dimension_payload_keys`, `no_meter`, `timestamp_in_future`, `timestamp_too_far_in_past`.
  * `error_count` - The number of errors of this type.
  * `sample_errors` - A list of sample errors of this type.
  """
  @type data_reason_error_types :: %{
          optional(:code) => term() | nil,
          optional(:error_count) => term() | nil,
          optional(:sample_errors) => [data_reason_error_types_sample_errors()] | nil,
          optional(String.t()) => term()
        }

  @typedoc """
  * `error_count` - The total error count within this window.
  * `error_types` - The error details.
  """
  @type data_reason :: %{
          optional(:error_count) => term() | nil,
          optional(:error_types) => [data_reason_error_types()] | nil,
          optional(String.t()) => term()
        }

  @typedoc """
  * `developer_message_summary` - Extra field included in the event's `data` when fetched from /v2/events.
  * `reason` - This contains information about why meter error happens.
  * `validation_end` - The end of the window that is encapsulated by this summary. Format: date-time.
  * `validation_start` - The start of the window that is encapsulated by this summary. Format: date-time.
  """
  @type data :: %{
          optional(:developer_message_summary) => term() | nil,
          optional(:reason) => data_reason() | nil,
          optional(:validation_end) => term() | nil,
          optional(:validation_start) => term() | nil,
          optional(String.t()) => term()
        }

  defstruct [
    :changes,
    :context,
    :created,
    :data,
    :id,
    :livemode,
    :object,
    :reason,
    :related_object,
    :snapshot_event,
    :type
  ]

  def lookup_type, do: "v1.billing.meter.error_report_triggered"

  def __nested_fields__ do
    %{
      "changes" => :raw,
      "data" => %{
        fields: %{
          "developer_message_summary" => :scalar,
          "reason" => %{
            fields: %{
              "error_count" => :scalar,
              "error_types" =>
                {:list,
                 %{
                   fields: %{
                     "code" => :scalar,
                     "error_count" => :scalar,
                     "sample_errors" =>
                       {:list,
                        %{
                          fields: %{
                            "error_message" => :scalar,
                            "request" => %{fields: %{"identifier" => :scalar}}
                          }
                        }}
                   }
                 }}
            }
          },
          "validation_end" => :scalar,
          "validation_start" => :scalar
        }
      },
      "reason" => %{
        fields: %{
          "request" => %{fields: %{"id" => :scalar, "idempotency_key" => :scalar}},
          "type" => :scalar
        }
      },
      "related_object" => %{fields: %{"id" => :scalar, "type" => :scalar, "url" => :scalar}}
    }
  end

  def fetch_related_object(%__MODULE__{related_object: %{url: url}} = event, client) do
    opts =
      case Map.get(event, :context) do
        nil -> []
        ctx -> [stripe_context: ctx]
      end

    Stripe.Client.request(client, :get, url, opts)
  end
end
