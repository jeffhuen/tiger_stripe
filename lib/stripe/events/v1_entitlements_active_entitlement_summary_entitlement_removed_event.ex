# File generated from our OpenAPI spec
defmodule Stripe.Events.V1EntitlementsActiveEntitlementSummaryEntitlementRemovedEvent do
  @moduledoc """
  Occurs when an entitlement is removed from a customer's active entitlement summary.
  """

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

  def lookup_type, do: "v1.entitlements.active_entitlement_summary.entitlement_removed"

  def fetch_related_object(%__MODULE__{related_object: %{"url" => url}} = event, client) do
    opts =
      case Map.get(event, :context) do
        nil -> []
        ctx -> [stripe_context: ctx]
      end

    Stripe.Client.request(client, :get, url, opts)
  end
end
