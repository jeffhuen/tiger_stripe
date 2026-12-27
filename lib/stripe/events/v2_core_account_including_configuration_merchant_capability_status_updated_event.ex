# File generated from our OpenAPI spec
defmodule Stripe.Events.V2CoreAccountIncludingConfigurationMerchantCapabilityStatusUpdatedEvent do
  @moduledoc """
  Occurs when the status of an Account's merchant configuration capability is updated.
  """

  @typedoc """
  * `updated_capability` - Open Enum. The capability which had its status updated. Possible values: `ach_debit_payments`, `acss_debit_payments`, `affirm_payments`, `afterpay_clearpay_payments`, `alma_payments`, `amazon_pay_payments`, `au_becs_debit_payments`, `bacs_debit_payments`, `bancontact_payments`, `billie_payments`, `blik_payments`, `blik_recurring_payments`, `boleto_payments`, `card_payments`, `cartes_bancaires_payments`, `cashapp_payments`, `eps_payments`, `fpx_payments`, `gb_bank_transfer_payments`, `grabpay_payments`, `ideal_payments`, `jcb_payments`, `jp_bank_transfer_payments`, `kakao_pay_payments`, `klarna_payments`, `konbini_payments`, `kr_card_payments`, `link_payments`, `mb_way_payments`, `mobilepay_payments`, `momo_payments`, `multibanco_payments`, `mx_bank_transfer_payments`, `naver_pay_payments`, `nz_bank_account_becs_debit_payments`, `oxxo_payments`, `p24_payments`, `payco_payments`, `paynow_payments`, `stripe_balance.payouts`, `paypay_payments`, `pay_by_bank_payments`, `pix_payments`, `promptpay_payments`, `revolut_pay_payments`, `samsung_pay_payments`, `satispay_payments`, `sepa_bank_transfer_payments`, `sepa_debit_payments`, `sequra_payments`, `sunbit_payments`, `swish_payments`, `twint_payments`, `us_bank_transfer_payments`, `wero_payments`, `zip_payments`.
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

  def lookup_type, do: "v2.core.account[configuration.merchant].capability_status_updated"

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
