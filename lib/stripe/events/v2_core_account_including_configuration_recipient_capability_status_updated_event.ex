# File generated from our OpenAPI spec
defmodule Stripe.Events.V2CoreAccountIncludingConfigurationRecipientCapabilityStatusUpdatedEvent do
  @moduledoc """
  Occurs when the status of an Account's recipient configuration capability is updated.
  """

  @typedoc """
  * `updated_capability` - Open Enum. The capability which had its status updated. Possible values: `bank_accounts.ach`, `bank_accounts.fedwire`, `bank_accounts.fps`, `bank_accounts.local`, `bank_accounts.rtp`, `bank_accounts.sepa`, `bank_accounts.sepa_instant`, `bank_accounts.swift`, `bank_accounts.wire`, `cards`, `stripe_balance.payouts`, `stripe_balance.stripe_transfers`, `stripe.transfers`.
  """
  @type data :: %{
          optional(:updated_capability) => term() | nil,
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

  def lookup_type, do: "v2.core.account[configuration.recipient].capability_status_updated"

  def __nested_fields__ do
    %{
      "changes" => %{fields: %{"after" => :raw, "before" => :raw}},
      "data" => %{fields: %{"updated_capability" => :scalar}},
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
