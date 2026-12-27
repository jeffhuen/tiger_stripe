# File generated from our OpenAPI spec
defmodule Stripe.EventTypes do
  @moduledoc false

  @doc "Maps thin event type strings to their per-event typed module."
  def event_type_to_module do
    %{
      "v1.account.application.authorized" => Stripe.Events.V1AccountApplicationAuthorizedEvent,
      "v1.account.application.deauthorized" =>
        Stripe.Events.V1AccountApplicationDeauthorizedEvent,
      "v1.account.business_type_changed" => Stripe.Events.V1AccountBusinessTypeChangedEvent,
      "v1.account.details_submitted" => Stripe.Events.V1AccountDetailsSubmittedEvent,
      "v1.account.external_account.created" => Stripe.Events.V1AccountExternalAccountCreatedEvent,
      "v1.account.external_account.default_for_currency_changed" =>
        Stripe.Events.V1AccountExternalAccountDefaultForCurrencyChangedEvent,
      "v1.account.external_account.deleted" => Stripe.Events.V1AccountExternalAccountDeletedEvent,
      "v1.account.external_account.errored" => Stripe.Events.V1AccountExternalAccountErroredEvent,
      "v1.account.external_account.payout_method_added" =>
        Stripe.Events.V1AccountExternalAccountPayoutMethodAddedEvent,
      "v1.account.external_account.payout_method_removed" =>
        Stripe.Events.V1AccountExternalAccountPayoutMethodRemovedEvent,
      "v1.account.external_account.tokenized_account_number_deactivated" =>
        Stripe.Events.V1AccountExternalAccountTokenizedAccountNumberDeactivatedEvent,
      "v1.account.external_account.updated" => Stripe.Events.V1AccountExternalAccountUpdatedEvent,
      "v1.account.external_account.verification_failed" =>
        Stripe.Events.V1AccountExternalAccountVerificationFailedEvent,
      "v1.account.requirements_changed" => Stripe.Events.V1AccountRequirementsChangedEvent,
      "v1.account.tos_acceptance_changed" => Stripe.Events.V1AccountTosAcceptanceChangedEvent,
      "v1.account.updated" => Stripe.Events.V1AccountUpdatedEvent,
      "v1.application_fee.created" => Stripe.Events.V1ApplicationFeeCreatedEvent,
      "v1.application_fee.refund.updated" => Stripe.Events.V1ApplicationFeeRefundUpdatedEvent,
      "v1.application_fee.refunded" => Stripe.Events.V1ApplicationFeeRefundedEvent,
      "v1.balance.available" => Stripe.Events.V1BalanceAvailableEvent,
      "v1.balance_settings.updated" => Stripe.Events.V1BalanceSettingsUpdatedEvent,
      "v1.billing.alert.triggered" => Stripe.Events.V1BillingAlertTriggeredEvent,
      "v1.billing.credit_balance_transaction.created" =>
        Stripe.Events.V1BillingCreditBalanceTransactionCreatedEvent,
      "v1.billing.credit_grant.created" => Stripe.Events.V1BillingCreditGrantCreatedEvent,
      "v1.billing.credit_grant.expires_at_changed" =>
        Stripe.Events.V1BillingCreditGrantExpiresAtChangedEvent,
      "v1.billing.credit_grant.updated" => Stripe.Events.V1BillingCreditGrantUpdatedEvent,
      "v1.billing.credit_grant.voided" => Stripe.Events.V1BillingCreditGrantVoidedEvent,
      "v1.billing.meter.created" => Stripe.Events.V1BillingMeterCreatedEvent,
      "v1.billing.meter.deactivated" => Stripe.Events.V1BillingMeterDeactivatedEvent,
      "v1.billing.meter.error_report_triggered" =>
        Stripe.Events.V1BillingMeterErrorReportTriggeredEvent,
      "v1.billing.meter.no_meter_found" => Stripe.Events.V1BillingMeterNoMeterFoundEvent,
      "v1.billing.meter.reactivated" => Stripe.Events.V1BillingMeterReactivatedEvent,
      "v1.billing.meter.updated" => Stripe.Events.V1BillingMeterUpdatedEvent,
      "v1.billing_portal.configuration.created" =>
        Stripe.Events.V1BillingPortalConfigurationCreatedEvent,
      "v1.billing_portal.configuration.deactivated" =>
        Stripe.Events.V1BillingPortalConfigurationDeactivatedEvent,
      "v1.billing_portal.configuration.features_changed" =>
        Stripe.Events.V1BillingPortalConfigurationFeaturesChangedEvent,
      "v1.billing_portal.configuration.reactivated" =>
        Stripe.Events.V1BillingPortalConfigurationReactivatedEvent,
      "v1.billing_portal.configuration.updated" =>
        Stripe.Events.V1BillingPortalConfigurationUpdatedEvent,
      "v1.billing_portal.session.created" => Stripe.Events.V1BillingPortalSessionCreatedEvent,
      "v1.capability.active" => Stripe.Events.V1CapabilityActiveEvent,
      "v1.capability.inactive" => Stripe.Events.V1CapabilityInactiveEvent,
      "v1.capability.requirements_changed" => Stripe.Events.V1CapabilityRequirementsChangedEvent,
      "v1.capability.unrequested" => Stripe.Events.V1CapabilityUnrequestedEvent,
      "v1.capability.updated" => Stripe.Events.V1CapabilityUpdatedEvent,
      "v1.cash_balance.funds_available" => Stripe.Events.V1CashBalanceFundsAvailableEvent,
      "v1.charge.balance_transaction_created" =>
        Stripe.Events.V1ChargeBalanceTransactionCreatedEvent,
      "v1.charge.captured" => Stripe.Events.V1ChargeCapturedEvent,
      "v1.charge.dispute.appeal_needs_response" =>
        Stripe.Events.V1ChargeDisputeAppealNeedsResponseEvent,
      "v1.charge.dispute.appeal_under_review" =>
        Stripe.Events.V1ChargeDisputeAppealUnderReviewEvent,
      "v1.charge.dispute.closed" => Stripe.Events.V1ChargeDisputeClosedEvent,
      "v1.charge.dispute.created" => Stripe.Events.V1ChargeDisputeCreatedEvent,
      "v1.charge.dispute.enhanced_eligibility_changed" =>
        Stripe.Events.V1ChargeDisputeEnhancedEligibilityChangedEvent,
      "v1.charge.dispute.evidence_due_by_changed" =>
        Stripe.Events.V1ChargeDisputeEvidenceDueByChangedEvent,
      "v1.charge.dispute.funds_reinstated" => Stripe.Events.V1ChargeDisputeFundsReinstatedEvent,
      "v1.charge.dispute.funds_withdrawn" => Stripe.Events.V1ChargeDisputeFundsWithdrawnEvent,
      "v1.charge.dispute.lost" => Stripe.Events.V1ChargeDisputeLostEvent,
      "v1.charge.dispute.needs_response" => Stripe.Events.V1ChargeDisputeNeedsResponseEvent,
      "v1.charge.dispute.prevented" => Stripe.Events.V1ChargeDisputePreventedEvent,
      "v1.charge.dispute.smart_disputes_available" =>
        Stripe.Events.V1ChargeDisputeSmartDisputesAvailableEvent,
      "v1.charge.dispute.smart_disputes_requires_evidence" =>
        Stripe.Events.V1ChargeDisputeSmartDisputesRequiresEvidenceEvent,
      "v1.charge.dispute.smart_disputes_unavailable" =>
        Stripe.Events.V1ChargeDisputeSmartDisputesUnavailableEvent,
      "v1.charge.dispute.under_review" => Stripe.Events.V1ChargeDisputeUnderReviewEvent,
      "v1.charge.dispute.updated" => Stripe.Events.V1ChargeDisputeUpdatedEvent,
      "v1.charge.dispute.warning_closed" => Stripe.Events.V1ChargeDisputeWarningClosedEvent,
      "v1.charge.dispute.warning_needs_response" =>
        Stripe.Events.V1ChargeDisputeWarningNeedsResponseEvent,
      "v1.charge.dispute.warning_under_review" =>
        Stripe.Events.V1ChargeDisputeWarningUnderReviewEvent,
      "v1.charge.dispute.won" => Stripe.Events.V1ChargeDisputeWonEvent,
      "v1.charge.disputed" => Stripe.Events.V1ChargeDisputedEvent,
      "v1.charge.expired" => Stripe.Events.V1ChargeExpiredEvent,
      "v1.charge.failed" => Stripe.Events.V1ChargeFailedEvent,
      "v1.charge.fraud_details_updated" => Stripe.Events.V1ChargeFraudDetailsUpdatedEvent,
      "v1.charge.pending" => Stripe.Events.V1ChargePendingEvent,
      "v1.charge.reauthorization_failed" => Stripe.Events.V1ChargeReauthorizationFailedEvent,
      "v1.charge.reauthorization_succeeded" =>
        Stripe.Events.V1ChargeReauthorizationSucceededEvent,
      "v1.charge.refund.updated" => Stripe.Events.V1ChargeRefundUpdatedEvent,
      "v1.charge.refunded" => Stripe.Events.V1ChargeRefundedEvent,
      "v1.charge.succeeded" => Stripe.Events.V1ChargeSucceededEvent,
      "v1.charge.updated" => Stripe.Events.V1ChargeUpdatedEvent,
      "v1.checkout.session.async_payment_failed" =>
        Stripe.Events.V1CheckoutSessionAsyncPaymentFailedEvent,
      "v1.checkout.session.async_payment_succeeded" =>
        Stripe.Events.V1CheckoutSessionAsyncPaymentSucceededEvent,
      "v1.checkout.session.completed" => Stripe.Events.V1CheckoutSessionCompletedEvent,
      "v1.checkout.session.created" => Stripe.Events.V1CheckoutSessionCreatedEvent,
      "v1.checkout.session.expired" => Stripe.Events.V1CheckoutSessionExpiredEvent,
      "v1.climate.order.canceled" => Stripe.Events.V1ClimateOrderCanceledEvent,
      "v1.climate.order.created" => Stripe.Events.V1ClimateOrderCreatedEvent,
      "v1.climate.order.delayed" => Stripe.Events.V1ClimateOrderDelayedEvent,
      "v1.climate.order.delivered" => Stripe.Events.V1ClimateOrderDeliveredEvent,
      "v1.climate.order.product_substituted" =>
        Stripe.Events.V1ClimateOrderProductSubstitutedEvent,
      "v1.climate.product.created" => Stripe.Events.V1ClimateProductCreatedEvent,
      "v1.climate.product.pricing_updated" => Stripe.Events.V1ClimateProductPricingUpdatedEvent,
      "v1.coupon.created" => Stripe.Events.V1CouponCreatedEvent,
      "v1.coupon.deleted" => Stripe.Events.V1CouponDeletedEvent,
      "v1.coupon.updated" => Stripe.Events.V1CouponUpdatedEvent,
      "v1.credit_note.created" => Stripe.Events.V1CreditNoteCreatedEvent,
      "v1.credit_note.updated" => Stripe.Events.V1CreditNoteUpdatedEvent,
      "v1.credit_note.voided" => Stripe.Events.V1CreditNoteVoidedEvent,
      "v1.customer.address_changed" => Stripe.Events.V1CustomerAddressChangedEvent,
      "v1.customer.created" => Stripe.Events.V1CustomerCreatedEvent,
      "v1.customer.default_source_changed" => Stripe.Events.V1CustomerDefaultSourceChangedEvent,
      "v1.customer.deleted" => Stripe.Events.V1CustomerDeletedEvent,
      "v1.customer.delinquent" => Stripe.Events.V1CustomerDelinquentEvent,
      "v1.customer.discount.created" => Stripe.Events.V1CustomerDiscountCreatedEvent,
      "v1.customer.discount.deleted" => Stripe.Events.V1CustomerDiscountDeletedEvent,
      "v1.customer.discount.source_changed" => Stripe.Events.V1CustomerDiscountSourceChangedEvent,
      "v1.customer.discount.updated" => Stripe.Events.V1CustomerDiscountUpdatedEvent,
      "v1.customer.invoice_settings_changed" =>
        Stripe.Events.V1CustomerInvoiceSettingsChangedEvent,
      "v1.customer.no_longer_delinquent" => Stripe.Events.V1CustomerNoLongerDelinquentEvent,
      "v1.customer.no_longer_tax_exempt" => Stripe.Events.V1CustomerNoLongerTaxExemptEvent,
      "v1.customer.source.errored" => Stripe.Events.V1CustomerSourceErroredEvent,
      "v1.customer.source.expiration_changed" =>
        Stripe.Events.V1CustomerSourceExpirationChangedEvent,
      "v1.customer.source.tokenized_account_number_deactivated" =>
        Stripe.Events.V1CustomerSourceTokenizedAccountNumberDeactivatedEvent,
      "v1.customer.source.validated" => Stripe.Events.V1CustomerSourceValidatedEvent,
      "v1.customer.source.verification_failed" =>
        Stripe.Events.V1CustomerSourceVerificationFailedEvent,
      "v1.customer.source.verified" => Stripe.Events.V1CustomerSourceVerifiedEvent,
      "v1.customer.subscription.active" => Stripe.Events.V1CustomerSubscriptionActiveEvent,
      "v1.customer.subscription.cancel_at_changed" =>
        Stripe.Events.V1CustomerSubscriptionCancelAtChangedEvent,
      "v1.customer.subscription.created" => Stripe.Events.V1CustomerSubscriptionCreatedEvent,
      "v1.customer.subscription.default_payment_method_changed" =>
        Stripe.Events.V1CustomerSubscriptionDefaultPaymentMethodChangedEvent,
      "v1.customer.subscription.deleted" => Stripe.Events.V1CustomerSubscriptionDeletedEvent,
      "v1.customer.subscription.incomplete" =>
        Stripe.Events.V1CustomerSubscriptionIncompleteEvent,
      "v1.customer.subscription.incomplete_expired" =>
        Stripe.Events.V1CustomerSubscriptionIncompleteExpiredEvent,
      "v1.customer.subscription.item_added" => Stripe.Events.V1CustomerSubscriptionItemAddedEvent,
      "v1.customer.subscription.item_price_changed" =>
        Stripe.Events.V1CustomerSubscriptionItemPriceChangedEvent,
      "v1.customer.subscription.item_quantity_changed" =>
        Stripe.Events.V1CustomerSubscriptionItemQuantityChangedEvent,
      "v1.customer.subscription.item_removed" =>
        Stripe.Events.V1CustomerSubscriptionItemRemovedEvent,
      "v1.customer.subscription.item_tax_rates_changed" =>
        Stripe.Events.V1CustomerSubscriptionItemTaxRatesChangedEvent,
      "v1.customer.subscription.past_due" => Stripe.Events.V1CustomerSubscriptionPastDueEvent,
      "v1.customer.subscription.paused" => Stripe.Events.V1CustomerSubscriptionPausedEvent,
      "v1.customer.subscription.pending_update_applied" =>
        Stripe.Events.V1CustomerSubscriptionPendingUpdateAppliedEvent,
      "v1.customer.subscription.pending_update_expired" =>
        Stripe.Events.V1CustomerSubscriptionPendingUpdateExpiredEvent,
      "v1.customer.subscription.resumed" => Stripe.Events.V1CustomerSubscriptionResumedEvent,
      "v1.customer.subscription.trial_end_changed" =>
        Stripe.Events.V1CustomerSubscriptionTrialEndChangedEvent,
      "v1.customer.subscription.trial_will_end" =>
        Stripe.Events.V1CustomerSubscriptionTrialWillEndEvent,
      "v1.customer.subscription.trialing" => Stripe.Events.V1CustomerSubscriptionTrialingEvent,
      "v1.customer.subscription.unpaid" => Stripe.Events.V1CustomerSubscriptionUnpaidEvent,
      "v1.customer.subscription.updated" => Stripe.Events.V1CustomerSubscriptionUpdatedEvent,
      "v1.customer.tax_exempt" => Stripe.Events.V1CustomerTaxExemptEvent,
      "v1.customer.tax_exempt_reverse" => Stripe.Events.V1CustomerTaxExemptReverseEvent,
      "v1.customer.tax_id.created" => Stripe.Events.V1CustomerTaxIdCreatedEvent,
      "v1.customer.tax_id.deleted" => Stripe.Events.V1CustomerTaxIdDeletedEvent,
      "v1.customer.tax_id.unavailable" => Stripe.Events.V1CustomerTaxIdUnavailableEvent,
      "v1.customer.tax_id.unverified" => Stripe.Events.V1CustomerTaxIdUnverifiedEvent,
      "v1.customer.tax_id.updated" => Stripe.Events.V1CustomerTaxIdUpdatedEvent,
      "v1.customer.tax_id.verified" => Stripe.Events.V1CustomerTaxIdVerifiedEvent,
      "v1.customer.updated" => Stripe.Events.V1CustomerUpdatedEvent,
      "v1.customer_cash_balance_transaction.created" =>
        Stripe.Events.V1CustomerCashBalanceTransactionCreatedEvent,
      "v1.entitlements.active_entitlement_summary.entitlement_added" =>
        Stripe.Events.V1EntitlementsActiveEntitlementSummaryEntitlementAddedEvent,
      "v1.entitlements.active_entitlement_summary.entitlement_removed" =>
        Stripe.Events.V1EntitlementsActiveEntitlementSummaryEntitlementRemovedEvent,
      "v1.entitlements.active_entitlement_summary.updated" =>
        Stripe.Events.V1EntitlementsActiveEntitlementSummaryUpdatedEvent,
      "v1.file.created" => Stripe.Events.V1FileCreatedEvent,
      "v1.financial_connections.account.account_numbers_updated" =>
        Stripe.Events.V1FinancialConnectionsAccountAccountNumbersUpdatedEvent,
      "v1.financial_connections.account.balance_refresh_failed" =>
        Stripe.Events.V1FinancialConnectionsAccountBalanceRefreshFailedEvent,
      "v1.financial_connections.account.balance_refresh_succeeded" =>
        Stripe.Events.V1FinancialConnectionsAccountBalanceRefreshSucceededEvent,
      "v1.financial_connections.account.created" =>
        Stripe.Events.V1FinancialConnectionsAccountCreatedEvent,
      "v1.financial_connections.account.deactivated" =>
        Stripe.Events.V1FinancialConnectionsAccountDeactivatedEvent,
      "v1.financial_connections.account.disconnected" =>
        Stripe.Events.V1FinancialConnectionsAccountDisconnectedEvent,
      "v1.financial_connections.account.expected_deactivation_date_updated" =>
        Stripe.Events.V1FinancialConnectionsAccountExpectedDeactivationDateUpdatedEvent,
      "v1.financial_connections.account.inferred_balances_refresh_failed" =>
        Stripe.Events.V1FinancialConnectionsAccountInferredBalancesRefreshFailedEvent,
      "v1.financial_connections.account.inferred_balances_refresh_succeeded" =>
        Stripe.Events.V1FinancialConnectionsAccountInferredBalancesRefreshSucceededEvent,
      "v1.financial_connections.account.ownership_refresh_failed" =>
        Stripe.Events.V1FinancialConnectionsAccountOwnershipRefreshFailedEvent,
      "v1.financial_connections.account.ownership_refresh_succeeded" =>
        Stripe.Events.V1FinancialConnectionsAccountOwnershipRefreshSucceededEvent,
      "v1.financial_connections.account.reactivated" =>
        Stripe.Events.V1FinancialConnectionsAccountReactivatedEvent,
      "v1.financial_connections.account.refreshed_balance" =>
        Stripe.Events.V1FinancialConnectionsAccountRefreshedBalanceEvent,
      "v1.financial_connections.account.refreshed_ownership" =>
        Stripe.Events.V1FinancialConnectionsAccountRefreshedOwnershipEvent,
      "v1.financial_connections.account.refreshed_transactions" =>
        Stripe.Events.V1FinancialConnectionsAccountRefreshedTransactionsEvent,
      "v1.financial_connections.account.risk_intelligence_refresh_failed" =>
        Stripe.Events.V1FinancialConnectionsAccountRiskIntelligenceRefreshFailedEvent,
      "v1.financial_connections.account.risk_intelligence_refresh_succeeded" =>
        Stripe.Events.V1FinancialConnectionsAccountRiskIntelligenceRefreshSucceededEvent,
      "v1.financial_connections.account.supported_payment_method_types_updated" =>
        Stripe.Events.V1FinancialConnectionsAccountSupportedPaymentMethodTypesUpdatedEvent,
      "v1.financial_connections.account.transactions_refresh_failed" =>
        Stripe.Events.V1FinancialConnectionsAccountTransactionsRefreshFailedEvent,
      "v1.financial_connections.account.transactions_refresh_succeeded" =>
        Stripe.Events.V1FinancialConnectionsAccountTransactionsRefreshSucceededEvent,
      "v1.financial_connections.account.upcoming_account_number_expiry" =>
        Stripe.Events.V1FinancialConnectionsAccountUpcomingAccountNumberExpiryEvent,
      "v1.financial_connections.account.upcoming_deactivation" =>
        Stripe.Events.V1FinancialConnectionsAccountUpcomingDeactivationEvent,
      "v1.identity.verification_session.canceled" =>
        Stripe.Events.V1IdentityVerificationSessionCanceledEvent,
      "v1.identity.verification_session.created" =>
        Stripe.Events.V1IdentityVerificationSessionCreatedEvent,
      "v1.identity.verification_session.processing" =>
        Stripe.Events.V1IdentityVerificationSessionProcessingEvent,
      "v1.identity.verification_session.redacted" =>
        Stripe.Events.V1IdentityVerificationSessionRedactedEvent,
      "v1.identity.verification_session.requires_input" =>
        Stripe.Events.V1IdentityVerificationSessionRequiresInputEvent,
      "v1.identity.verification_session.verified" =>
        Stripe.Events.V1IdentityVerificationSessionVerifiedEvent,
      "v1.invoice.created" => Stripe.Events.V1InvoiceCreatedEvent,
      "v1.invoice.deleted" => Stripe.Events.V1InvoiceDeletedEvent,
      "v1.invoice.discount_added" => Stripe.Events.V1InvoiceDiscountAddedEvent,
      "v1.invoice.discount_removed" => Stripe.Events.V1InvoiceDiscountRemovedEvent,
      "v1.invoice.finalization_failed" => Stripe.Events.V1InvoiceFinalizationFailedEvent,
      "v1.invoice.finalized" => Stripe.Events.V1InvoiceFinalizedEvent,
      "v1.invoice.line_item_added" => Stripe.Events.V1InvoiceLineItemAddedEvent,
      "v1.invoice.line_item_pricing_changed" =>
        Stripe.Events.V1InvoiceLineItemPricingChangedEvent,
      "v1.invoice.line_item_quantity_changed" =>
        Stripe.Events.V1InvoiceLineItemQuantityChangedEvent,
      "v1.invoice.line_item_removed" => Stripe.Events.V1InvoiceLineItemRemovedEvent,
      "v1.invoice.marked_uncollectible" => Stripe.Events.V1InvoiceMarkedUncollectibleEvent,
      "v1.invoice.overdue" => Stripe.Events.V1InvoiceOverdueEvent,
      "v1.invoice.overpaid" => Stripe.Events.V1InvoiceOverpaidEvent,
      "v1.invoice.paid" => Stripe.Events.V1InvoicePaidEvent,
      "v1.invoice.payment_action_required" => Stripe.Events.V1InvoicePaymentActionRequiredEvent,
      "v1.invoice.payment_attempt_required" => Stripe.Events.V1InvoicePaymentAttemptRequiredEvent,
      "v1.invoice.payment_failed" => Stripe.Events.V1InvoicePaymentFailedEvent,
      "v1.invoice.payment_succeeded" => Stripe.Events.V1InvoicePaymentSucceededEvent,
      "v1.invoice.sent" => Stripe.Events.V1InvoiceSentEvent,
      "v1.invoice.upcoming" => Stripe.Events.V1InvoiceUpcomingEvent,
      "v1.invoice.updated" => Stripe.Events.V1InvoiceUpdatedEvent,
      "v1.invoice.voided" => Stripe.Events.V1InvoiceVoidedEvent,
      "v1.invoice.will_be_due" => Stripe.Events.V1InvoiceWillBeDueEvent,
      "v1.invoice_payment.canceled" => Stripe.Events.V1InvoicePaymentCanceledEvent,
      "v1.invoice_payment.open" => Stripe.Events.V1InvoicePaymentOpenEvent,
      "v1.invoice_payment.paid" => Stripe.Events.V1InvoicePaymentPaidEvent,
      "v1.invoiceitem.amount_changed" => Stripe.Events.V1InvoiceitemAmountChangedEvent,
      "v1.invoiceitem.created" => Stripe.Events.V1InvoiceitemCreatedEvent,
      "v1.invoiceitem.deleted" => Stripe.Events.V1InvoiceitemDeletedEvent,
      "v1.invoiceitem.discount_added" => Stripe.Events.V1InvoiceitemDiscountAddedEvent,
      "v1.invoiceitem.discount_removed" => Stripe.Events.V1InvoiceitemDiscountRemovedEvent,
      "v1.issuing_authorization.closed" => Stripe.Events.V1IssuingAuthorizationClosedEvent,
      "v1.issuing_authorization.created" => Stripe.Events.V1IssuingAuthorizationCreatedEvent,
      "v1.issuing_authorization.expired" => Stripe.Events.V1IssuingAuthorizationExpiredEvent,
      "v1.issuing_authorization.request" => Stripe.Events.V1IssuingAuthorizationRequestEvent,
      "v1.issuing_authorization.reversed" => Stripe.Events.V1IssuingAuthorizationReversedEvent,
      "v1.issuing_authorization.updated" => Stripe.Events.V1IssuingAuthorizationUpdatedEvent,
      "v1.issuing_card.activated" => Stripe.Events.V1IssuingCardActivatedEvent,
      "v1.issuing_card.canceled" => Stripe.Events.V1IssuingCardCanceledEvent,
      "v1.issuing_card.card_delivered" => Stripe.Events.V1IssuingCardCardDeliveredEvent,
      "v1.issuing_card.card_delivery_failed" =>
        Stripe.Events.V1IssuingCardCardDeliveryFailedEvent,
      "v1.issuing_card.card_returned" => Stripe.Events.V1IssuingCardCardReturnedEvent,
      "v1.issuing_card.card_shipped" => Stripe.Events.V1IssuingCardCardShippedEvent,
      "v1.issuing_card.created" => Stripe.Events.V1IssuingCardCreatedEvent,
      "v1.issuing_card.deactivated" => Stripe.Events.V1IssuingCardDeactivatedEvent,
      "v1.issuing_card.offline_pin_active" => Stripe.Events.V1IssuingCardOfflinePinActiveEvent,
      "v1.issuing_card.offline_pin_blocked" => Stripe.Events.V1IssuingCardOfflinePinBlockedEvent,
      "v1.issuing_card.offline_pin_updating" =>
        Stripe.Events.V1IssuingCardOfflinePinUpdatingEvent,
      "v1.issuing_card.online_pin_active" => Stripe.Events.V1IssuingCardOnlinePinActiveEvent,
      "v1.issuing_card.online_pin_blocked" => Stripe.Events.V1IssuingCardOnlinePinBlockedEvent,
      "v1.issuing_card.replaced" => Stripe.Events.V1IssuingCardReplacedEvent,
      "v1.issuing_card.updated" => Stripe.Events.V1IssuingCardUpdatedEvent,
      "v1.issuing_cardholder.activated" => Stripe.Events.V1IssuingCardholderActivatedEvent,
      "v1.issuing_cardholder.billing_address_changed" =>
        Stripe.Events.V1IssuingCardholderBillingAddressChangedEvent,
      "v1.issuing_cardholder.blocked" => Stripe.Events.V1IssuingCardholderBlockedEvent,
      "v1.issuing_cardholder.created" => Stripe.Events.V1IssuingCardholderCreatedEvent,
      "v1.issuing_cardholder.deactivated" => Stripe.Events.V1IssuingCardholderDeactivatedEvent,
      "v1.issuing_cardholder.requirements_changed" =>
        Stripe.Events.V1IssuingCardholderRequirementsChangedEvent,
      "v1.issuing_cardholder.spending_controls_changed" =>
        Stripe.Events.V1IssuingCardholderSpendingControlsChangedEvent,
      "v1.issuing_cardholder.updated" => Stripe.Events.V1IssuingCardholderUpdatedEvent,
      "v1.issuing_dispute.closed" => Stripe.Events.V1IssuingDisputeClosedEvent,
      "v1.issuing_dispute.created" => Stripe.Events.V1IssuingDisputeCreatedEvent,
      "v1.issuing_dispute.expired" => Stripe.Events.V1IssuingDisputeExpiredEvent,
      "v1.issuing_dispute.funds_reinstated" => Stripe.Events.V1IssuingDisputeFundsReinstatedEvent,
      "v1.issuing_dispute.funds_rescinded" => Stripe.Events.V1IssuingDisputeFundsRescindedEvent,
      "v1.issuing_dispute.lost" => Stripe.Events.V1IssuingDisputeLostEvent,
      "v1.issuing_dispute.submitted" => Stripe.Events.V1IssuingDisputeSubmittedEvent,
      "v1.issuing_dispute.updated" => Stripe.Events.V1IssuingDisputeUpdatedEvent,
      "v1.issuing_dispute.won" => Stripe.Events.V1IssuingDisputeWonEvent,
      "v1.issuing_personalization_design.activated" =>
        Stripe.Events.V1IssuingPersonalizationDesignActivatedEvent,
      "v1.issuing_personalization_design.created" =>
        Stripe.Events.V1IssuingPersonalizationDesignCreatedEvent,
      "v1.issuing_personalization_design.deactivated" =>
        Stripe.Events.V1IssuingPersonalizationDesignDeactivatedEvent,
      "v1.issuing_personalization_design.rejected" =>
        Stripe.Events.V1IssuingPersonalizationDesignRejectedEvent,
      "v1.issuing_personalization_design.updated" =>
        Stripe.Events.V1IssuingPersonalizationDesignUpdatedEvent,
      "v1.issuing_token.activated" => Stripe.Events.V1IssuingTokenActivatedEvent,
      "v1.issuing_token.created" => Stripe.Events.V1IssuingTokenCreatedEvent,
      "v1.issuing_token.deleted" => Stripe.Events.V1IssuingTokenDeletedEvent,
      "v1.issuing_token.migrated" => Stripe.Events.V1IssuingTokenMigratedEvent,
      "v1.issuing_token.suspended" => Stripe.Events.V1IssuingTokenSuspendedEvent,
      "v1.issuing_token.updated" => Stripe.Events.V1IssuingTokenUpdatedEvent,
      "v1.issuing_transaction.created" => Stripe.Events.V1IssuingTransactionCreatedEvent,
      "v1.issuing_transaction.dispute_linked" =>
        Stripe.Events.V1IssuingTransactionDisputeLinkedEvent,
      "v1.issuing_transaction.purchase_details_receipt_updated" =>
        Stripe.Events.V1IssuingTransactionPurchaseDetailsReceiptUpdatedEvent,
      "v1.issuing_transaction.updated" => Stripe.Events.V1IssuingTransactionUpdatedEvent,
      "v1.mandate.active" => Stripe.Events.V1MandateActiveEvent,
      "v1.mandate.inactive" => Stripe.Events.V1MandateInactiveEvent,
      "v1.mandate.pending" => Stripe.Events.V1MandatePendingEvent,
      "v1.mandate.updated" => Stripe.Events.V1MandateUpdatedEvent,
      "v1.payment_attempt_record_entry.anomalous_guaranteed" =>
        Stripe.Events.V1PaymentAttemptRecordEntryAnomalousGuaranteedEvent,
      "v1.payment_attempt_record_entry.authenticated" =>
        Stripe.Events.V1PaymentAttemptRecordEntryAuthenticatedEvent,
      "v1.payment_attempt_record_entry.authorized" =>
        Stripe.Events.V1PaymentAttemptRecordEntryAuthorizedEvent,
      "v1.payment_attempt_record_entry.canceled" =>
        Stripe.Events.V1PaymentAttemptRecordEntryCanceledEvent,
      "v1.payment_attempt_record_entry.capture_initiated" =>
        Stripe.Events.V1PaymentAttemptRecordEntryCaptureInitiatedEvent,
      "v1.payment_attempt_record_entry.capture_settled" =>
        Stripe.Events.V1PaymentAttemptRecordEntryCaptureSettledEvent,
      "v1.payment_attempt_record_entry.failed" =>
        Stripe.Events.V1PaymentAttemptRecordEntryFailedEvent,
      "v1.payment_attempt_record_entry.guaranteed" =>
        Stripe.Events.V1PaymentAttemptRecordEntryGuaranteedEvent,
      "v1.payment_attempt_record_entry.initiated" =>
        Stripe.Events.V1PaymentAttemptRecordEntryInitiatedEvent,
      "v1.payment_attempt_record_entry.refund_failed" =>
        Stripe.Events.V1PaymentAttemptRecordEntryRefundFailedEvent,
      "v1.payment_attempt_record_entry.refund_initiated" =>
        Stripe.Events.V1PaymentAttemptRecordEntryRefundInitiatedEvent,
      "v1.payment_attempt_record_entry.refunded" =>
        Stripe.Events.V1PaymentAttemptRecordEntryRefundedEvent,
      "v1.payment_intent.amount_capturable_updated" =>
        Stripe.Events.V1PaymentIntentAmountCapturableUpdatedEvent,
      "v1.payment_intent.canceled" => Stripe.Events.V1PaymentIntentCanceledEvent,
      "v1.payment_intent.created" => Stripe.Events.V1PaymentIntentCreatedEvent,
      "v1.payment_intent.partially_funded" => Stripe.Events.V1PaymentIntentPartiallyFundedEvent,
      "v1.payment_intent.payment_failed" => Stripe.Events.V1PaymentIntentPaymentFailedEvent,
      "v1.payment_intent.processing" => Stripe.Events.V1PaymentIntentProcessingEvent,
      "v1.payment_intent.requires_action" => Stripe.Events.V1PaymentIntentRequiresActionEvent,
      "v1.payment_intent.requires_capture" => Stripe.Events.V1PaymentIntentRequiresCaptureEvent,
      "v1.payment_intent.requires_reauthorization" =>
        Stripe.Events.V1PaymentIntentRequiresReauthorizationEvent,
      "v1.payment_intent.succeeded" => Stripe.Events.V1PaymentIntentSucceededEvent,
      "v1.payment_link.activated" => Stripe.Events.V1PaymentLinkActivatedEvent,
      "v1.payment_link.created" => Stripe.Events.V1PaymentLinkCreatedEvent,
      "v1.payment_link.deactivated" => Stripe.Events.V1PaymentLinkDeactivatedEvent,
      "v1.payment_link.updated" => Stripe.Events.V1PaymentLinkUpdatedEvent,
      "v1.payment_method.allow_redisplay_changed" =>
        Stripe.Events.V1PaymentMethodAllowRedisplayChangedEvent,
      "v1.payment_method.attached" => Stripe.Events.V1PaymentMethodAttachedEvent,
      "v1.payment_method.automatically_updated" =>
        Stripe.Events.V1PaymentMethodAutomaticallyUpdatedEvent,
      "v1.payment_method.created" => Stripe.Events.V1PaymentMethodCreatedEvent,
      "v1.payment_method.detached" => Stripe.Events.V1PaymentMethodDetachedEvent,
      "v1.payment_method.updated" => Stripe.Events.V1PaymentMethodUpdatedEvent,
      "v1.payout.canceled" => Stripe.Events.V1PayoutCanceledEvent,
      "v1.payout.created" => Stripe.Events.V1PayoutCreatedEvent,
      "v1.payout.failed" => Stripe.Events.V1PayoutFailedEvent,
      "v1.payout.in_transit" => Stripe.Events.V1PayoutInTransitEvent,
      "v1.payout.paid" => Stripe.Events.V1PayoutPaidEvent,
      "v1.payout.reconciliation_completed" => Stripe.Events.V1PayoutReconciliationCompletedEvent,
      "v1.payout.updated" => Stripe.Events.V1PayoutUpdatedEvent,
      "v1.person.address_changed" => Stripe.Events.V1PersonAddressChangedEvent,
      "v1.person.created" => Stripe.Events.V1PersonCreatedEvent,
      "v1.person.deleted" => Stripe.Events.V1PersonDeletedEvent,
      "v1.person.id_number_changed" => Stripe.Events.V1PersonIdNumberChangedEvent,
      "v1.person.relationship_changed" => Stripe.Events.V1PersonRelationshipChangedEvent,
      "v1.person.requirements_changed" => Stripe.Events.V1PersonRequirementsChangedEvent,
      "v1.person.updated" => Stripe.Events.V1PersonUpdatedEvent,
      "v1.plan.created" => Stripe.Events.V1PlanCreatedEvent,
      "v1.plan.deleted" => Stripe.Events.V1PlanDeletedEvent,
      "v1.plan.updated" => Stripe.Events.V1PlanUpdatedEvent,
      "v1.price.activated" => Stripe.Events.V1PriceActivatedEvent,
      "v1.price.created" => Stripe.Events.V1PriceCreatedEvent,
      "v1.price.deactivated" => Stripe.Events.V1PriceDeactivatedEvent,
      "v1.price.deleted" => Stripe.Events.V1PriceDeletedEvent,
      "v1.price.lookup_key_changed" => Stripe.Events.V1PriceLookupKeyChangedEvent,
      "v1.price.tax_behavior_changed" => Stripe.Events.V1PriceTaxBehaviorChangedEvent,
      "v1.price.updated" => Stripe.Events.V1PriceUpdatedEvent,
      "v1.product.activated" => Stripe.Events.V1ProductActivatedEvent,
      "v1.product.created" => Stripe.Events.V1ProductCreatedEvent,
      "v1.product.deactivated" => Stripe.Events.V1ProductDeactivatedEvent,
      "v1.product.default_price_changed" => Stripe.Events.V1ProductDefaultPriceChangedEvent,
      "v1.product.deleted" => Stripe.Events.V1ProductDeletedEvent,
      "v1.product.tax_code_changed" => Stripe.Events.V1ProductTaxCodeChangedEvent,
      "v1.product.updated" => Stripe.Events.V1ProductUpdatedEvent,
      "v1.promotion_code.created" => Stripe.Events.V1PromotionCodeCreatedEvent,
      "v1.promotion_code.fully_redeemed" => Stripe.Events.V1PromotionCodeFullyRedeemedEvent,
      "v1.promotion_code.updated" => Stripe.Events.V1PromotionCodeUpdatedEvent,
      "v1.quote.accepted" => Stripe.Events.V1QuoteAcceptedEvent,
      "v1.quote.canceled" => Stripe.Events.V1QuoteCanceledEvent,
      "v1.quote.created" => Stripe.Events.V1QuoteCreatedEvent,
      "v1.quote.finalized" => Stripe.Events.V1QuoteFinalizedEvent,
      "v1.radar.early_fraud_warning.actionable_changed" =>
        Stripe.Events.V1RadarEarlyFraudWarningActionableChangedEvent,
      "v1.radar.early_fraud_warning.created" =>
        Stripe.Events.V1RadarEarlyFraudWarningCreatedEvent,
      "v1.radar.early_fraud_warning.updated" =>
        Stripe.Events.V1RadarEarlyFraudWarningUpdatedEvent,
      "v1.refund.canceled" => Stripe.Events.V1RefundCanceledEvent,
      "v1.refund.created" => Stripe.Events.V1RefundCreatedEvent,
      "v1.refund.failed" => Stripe.Events.V1RefundFailedEvent,
      "v1.refund.pending" => Stripe.Events.V1RefundPendingEvent,
      "v1.refund.requires_action" => Stripe.Events.V1RefundRequiresActionEvent,
      "v1.refund.succeeded" => Stripe.Events.V1RefundSucceededEvent,
      "v1.refund.updated" => Stripe.Events.V1RefundUpdatedEvent,
      "v1.reporting.report_type.data_available" =>
        Stripe.Events.V1ReportingReportTypeDataAvailableEvent,
      "v1.reserve.hold.release_schedule_changed" =>
        Stripe.Events.V1ReserveHoldReleaseScheduleChangedEvent,
      "v1.reserve.plan.percent_changed" => Stripe.Events.V1ReservePlanPercentChangedEvent,
      "v1.review.approved" => Stripe.Events.V1ReviewApprovedEvent,
      "v1.review.closed" => Stripe.Events.V1ReviewClosedEvent,
      "v1.review.opened" => Stripe.Events.V1ReviewOpenedEvent,
      "v1.setup_intent.canceled" => Stripe.Events.V1SetupIntentCanceledEvent,
      "v1.setup_intent.created" => Stripe.Events.V1SetupIntentCreatedEvent,
      "v1.setup_intent.processing" => Stripe.Events.V1SetupIntentProcessingEvent,
      "v1.setup_intent.requires_action" => Stripe.Events.V1SetupIntentRequiresActionEvent,
      "v1.setup_intent.requires_confirmation" =>
        Stripe.Events.V1SetupIntentRequiresConfirmationEvent,
      "v1.setup_intent.requires_payment_method" =>
        Stripe.Events.V1SetupIntentRequiresPaymentMethodEvent,
      "v1.setup_intent.setup_failed" => Stripe.Events.V1SetupIntentSetupFailedEvent,
      "v1.setup_intent.succeeded" => Stripe.Events.V1SetupIntentSucceededEvent,
      "v1.sigma.scheduled_query_run.created" =>
        Stripe.Events.V1SigmaScheduledQueryRunCreatedEvent,
      "v1.source.canceled" => Stripe.Events.V1SourceCanceledEvent,
      "v1.source.chargeable" => Stripe.Events.V1SourceChargeableEvent,
      "v1.source.consumed" => Stripe.Events.V1SourceConsumedEvent,
      "v1.source.failed" => Stripe.Events.V1SourceFailedEvent,
      "v1.source.mandate_notification.pending" =>
        Stripe.Events.V1SourceMandateNotificationPendingEvent,
      "v1.source.mandate_notification.submitted" =>
        Stripe.Events.V1SourceMandateNotificationSubmittedEvent,
      "v1.source.mandate_revoked" => Stripe.Events.V1SourceMandateRevokedEvent,
      "v1.source.pending" => Stripe.Events.V1SourcePendingEvent,
      "v1.source.refund_attributes_required" =>
        Stripe.Events.V1SourceRefundAttributesRequiredEvent,
      "v1.source.transaction.failed" => Stripe.Events.V1SourceTransactionFailedEvent,
      "v1.source.transaction.pending" => Stripe.Events.V1SourceTransactionPendingEvent,
      "v1.source.transaction.succeeded" => Stripe.Events.V1SourceTransactionSucceededEvent,
      "v1.subscription_schedule.aborted" => Stripe.Events.V1SubscriptionScheduleAbortedEvent,
      "v1.subscription_schedule.canceled" => Stripe.Events.V1SubscriptionScheduleCanceledEvent,
      "v1.subscription_schedule.completed" => Stripe.Events.V1SubscriptionScheduleCompletedEvent,
      "v1.subscription_schedule.created" => Stripe.Events.V1SubscriptionScheduleCreatedEvent,
      "v1.subscription_schedule.expiring" => Stripe.Events.V1SubscriptionScheduleExpiringEvent,
      "v1.subscription_schedule.phase_added" =>
        Stripe.Events.V1SubscriptionSchedulePhaseAddedEvent,
      "v1.subscription_schedule.phase_default_tax_rates_changed" =>
        Stripe.Events.V1SubscriptionSchedulePhaseDefaultTaxRatesChangedEvent,
      "v1.subscription_schedule.phase_end_date_changed" =>
        Stripe.Events.V1SubscriptionSchedulePhaseEndDateChangedEvent,
      "v1.subscription_schedule.phase_removed" =>
        Stripe.Events.V1SubscriptionSchedulePhaseRemovedEvent,
      "v1.subscription_schedule.phase_started" =>
        Stripe.Events.V1SubscriptionSchedulePhaseStartedEvent,
      "v1.subscription_schedule.phase_trial_end_changed" =>
        Stripe.Events.V1SubscriptionSchedulePhaseTrialEndChangedEvent,
      "v1.subscription_schedule.released" => Stripe.Events.V1SubscriptionScheduleReleasedEvent,
      "v1.subscription_schedule.updated" => Stripe.Events.V1SubscriptionScheduleUpdatedEvent,
      "v1.tax.settings.active" => Stripe.Events.V1TaxSettingsActiveEvent,
      "v1.tax.settings.pending" => Stripe.Events.V1TaxSettingsPendingEvent,
      "v1.tax.settings.updated" => Stripe.Events.V1TaxSettingsUpdatedEvent,
      "v1.tax_rate.activated" => Stripe.Events.V1TaxRateActivatedEvent,
      "v1.tax_rate.created" => Stripe.Events.V1TaxRateCreatedEvent,
      "v1.tax_rate.deactivated" => Stripe.Events.V1TaxRateDeactivatedEvent,
      "v1.tax_rate.updated" => Stripe.Events.V1TaxRateUpdatedEvent,
      "v1.terminal.reader.action_failed" => Stripe.Events.V1TerminalReaderActionFailedEvent,
      "v1.terminal.reader.action_succeeded" => Stripe.Events.V1TerminalReaderActionSucceededEvent,
      "v1.terminal.reader.action_updated" => Stripe.Events.V1TerminalReaderActionUpdatedEvent,
      "v1.test_helpers.test_clock.advancing" =>
        Stripe.Events.V1TestHelpersTestClockAdvancingEvent,
      "v1.test_helpers.test_clock.created" => Stripe.Events.V1TestHelpersTestClockCreatedEvent,
      "v1.test_helpers.test_clock.deleted" => Stripe.Events.V1TestHelpersTestClockDeletedEvent,
      "v1.test_helpers.test_clock.internal_failure" =>
        Stripe.Events.V1TestHelpersTestClockInternalFailureEvent,
      "v1.test_helpers.test_clock.ready" => Stripe.Events.V1TestHelpersTestClockReadyEvent,
      "v1.topup.canceled" => Stripe.Events.V1TopupCanceledEvent,
      "v1.topup.created" => Stripe.Events.V1TopupCreatedEvent,
      "v1.topup.failed" => Stripe.Events.V1TopupFailedEvent,
      "v1.topup.reversed" => Stripe.Events.V1TopupReversedEvent,
      "v1.topup.succeeded" => Stripe.Events.V1TopupSucceededEvent,
      "v1.transfer.created" => Stripe.Events.V1TransferCreatedEvent,
      "v1.transfer.reversed" => Stripe.Events.V1TransferReversedEvent,
      "v1.transfer.updated" => Stripe.Events.V1TransferUpdatedEvent,
      "v1.treasury.received_debit.failed" => Stripe.Events.V1TreasuryReceivedDebitFailedEvent,
      "v1.treasury.received_debit.succeeded" =>
        Stripe.Events.V1TreasuryReceivedDebitSucceededEvent,
      "v2.commerce.product_catalog.imports.failed" =>
        Stripe.Events.V2CommerceProductCatalogImportsFailedEvent,
      "v2.commerce.product_catalog.imports.processing" =>
        Stripe.Events.V2CommerceProductCatalogImportsProcessingEvent,
      "v2.commerce.product_catalog.imports.succeeded" =>
        Stripe.Events.V2CommerceProductCatalogImportsSucceededEvent,
      "v2.commerce.product_catalog.imports.succeeded_with_errors" =>
        Stripe.Events.V2CommerceProductCatalogImportsSucceededWithErrorsEvent,
      "v2.core.account.closed" => Stripe.Events.V2CoreAccountClosedEvent,
      "v2.core.account.connected" => Stripe.Events.V2CoreAccountConnectedEvent,
      "v2.core.account.created" => Stripe.Events.V2CoreAccountCreatedEvent,
      "v2.core.account.disconnected" => Stripe.Events.V2CoreAccountDisconnectedEvent,
      "v2.core.account.updated" => Stripe.Events.V2CoreAccountUpdatedEvent,
      "v2.core.account[configuration.customer].capability_status_updated" =>
        Stripe.Events.V2CoreAccountIncludingConfigurationCustomerCapabilityStatusUpdatedEvent,
      "v2.core.account[configuration.customer].updated" =>
        Stripe.Events.V2CoreAccountIncludingConfigurationCustomerUpdatedEvent,
      "v2.core.account[configuration.merchant].capability_status_updated" =>
        Stripe.Events.V2CoreAccountIncludingConfigurationMerchantCapabilityStatusUpdatedEvent,
      "v2.core.account[configuration.merchant].updated" =>
        Stripe.Events.V2CoreAccountIncludingConfigurationMerchantUpdatedEvent,
      "v2.core.account[configuration.recipient].capability_status_updated" =>
        Stripe.Events.V2CoreAccountIncludingConfigurationRecipientCapabilityStatusUpdatedEvent,
      "v2.core.account[configuration.recipient].updated" =>
        Stripe.Events.V2CoreAccountIncludingConfigurationRecipientUpdatedEvent,
      "v2.core.account[defaults].updated" =>
        Stripe.Events.V2CoreAccountIncludingDefaultsUpdatedEvent,
      "v2.core.account[future_requirements].updated" =>
        Stripe.Events.V2CoreAccountIncludingFutureRequirementsUpdatedEvent,
      "v2.core.account[identity].updated" =>
        Stripe.Events.V2CoreAccountIncludingIdentityUpdatedEvent,
      "v2.core.account[requirements].updated" =>
        Stripe.Events.V2CoreAccountIncludingRequirementsUpdatedEvent,
      "v2.core.account_link.returned" => Stripe.Events.V2CoreAccountLinkReturnedEvent,
      "v2.core.account_person.created" => Stripe.Events.V2CoreAccountPersonCreatedEvent,
      "v2.core.account_person.deleted" => Stripe.Events.V2CoreAccountPersonDeletedEvent,
      "v2.core.account_person.updated" => Stripe.Events.V2CoreAccountPersonUpdatedEvent,
      "v2.core.claimable_sandbox.claimed" => Stripe.Events.V2CoreClaimableSandboxClaimedEvent,
      "v2.core.claimable_sandbox.created" => Stripe.Events.V2CoreClaimableSandboxCreatedEvent,
      "v2.core.claimable_sandbox.expired" => Stripe.Events.V2CoreClaimableSandboxExpiredEvent,
      "v2.core.claimable_sandbox.expiring" => Stripe.Events.V2CoreClaimableSandboxExpiringEvent,
      "v2.core.claimable_sandbox.updated" => Stripe.Events.V2CoreClaimableSandboxUpdatedEvent,
      "v2.core.event_destination.ping" => Stripe.Events.V2CoreEventDestinationPingEvent,
      "v2.money_management.adjustment.created" =>
        Stripe.Events.V2MoneyManagementAdjustmentCreatedEvent,
      "v2.money_management.financial_account.created" =>
        Stripe.Events.V2MoneyManagementFinancialAccountCreatedEvent,
      "v2.money_management.financial_account.updated" =>
        Stripe.Events.V2MoneyManagementFinancialAccountUpdatedEvent,
      "v2.money_management.financial_address.activated" =>
        Stripe.Events.V2MoneyManagementFinancialAddressActivatedEvent,
      "v2.money_management.financial_address.failed" =>
        Stripe.Events.V2MoneyManagementFinancialAddressFailedEvent,
      "v2.money_management.inbound_transfer.available" =>
        Stripe.Events.V2MoneyManagementInboundTransferAvailableEvent,
      "v2.money_management.inbound_transfer.bank_debit_failed" =>
        Stripe.Events.V2MoneyManagementInboundTransferBankDebitFailedEvent,
      "v2.money_management.inbound_transfer.bank_debit_processing" =>
        Stripe.Events.V2MoneyManagementInboundTransferBankDebitProcessingEvent,
      "v2.money_management.inbound_transfer.bank_debit_queued" =>
        Stripe.Events.V2MoneyManagementInboundTransferBankDebitQueuedEvent,
      "v2.money_management.inbound_transfer.bank_debit_returned" =>
        Stripe.Events.V2MoneyManagementInboundTransferBankDebitReturnedEvent,
      "v2.money_management.inbound_transfer.bank_debit_succeeded" =>
        Stripe.Events.V2MoneyManagementInboundTransferBankDebitSucceededEvent,
      "v2.money_management.outbound_payment.canceled" =>
        Stripe.Events.V2MoneyManagementOutboundPaymentCanceledEvent,
      "v2.money_management.outbound_payment.created" =>
        Stripe.Events.V2MoneyManagementOutboundPaymentCreatedEvent,
      "v2.money_management.outbound_payment.failed" =>
        Stripe.Events.V2MoneyManagementOutboundPaymentFailedEvent,
      "v2.money_management.outbound_payment.posted" =>
        Stripe.Events.V2MoneyManagementOutboundPaymentPostedEvent,
      "v2.money_management.outbound_payment.returned" =>
        Stripe.Events.V2MoneyManagementOutboundPaymentReturnedEvent,
      "v2.money_management.outbound_payment.under_review" =>
        Stripe.Events.V2MoneyManagementOutboundPaymentUnderReviewEvent,
      "v2.money_management.outbound_payment.updated" =>
        Stripe.Events.V2MoneyManagementOutboundPaymentUpdatedEvent,
      "v2.money_management.payout_intent.canceled" =>
        Stripe.Events.V2MoneyManagementPayoutIntentCanceledEvent,
      "v2.money_management.payout_intent.created" =>
        Stripe.Events.V2MoneyManagementPayoutIntentCreatedEvent,
      "v2.money_management.payout_intent.pending" =>
        Stripe.Events.V2MoneyManagementPayoutIntentPendingEvent,
      "v2.money_management.payout_intent.posted" =>
        Stripe.Events.V2MoneyManagementPayoutIntentPostedEvent,
      "v2.money_management.payout_intent.processing" =>
        Stripe.Events.V2MoneyManagementPayoutIntentProcessingEvent,
      "v2.money_management.payout_intent.requires_action" =>
        Stripe.Events.V2MoneyManagementPayoutIntentRequiresActionEvent,
      "v2.money_management.payout_intent.updated" =>
        Stripe.Events.V2MoneyManagementPayoutIntentUpdatedEvent,
      "v2.money_management.payout_method.created" =>
        Stripe.Events.V2MoneyManagementPayoutMethodCreatedEvent,
      "v2.money_management.payout_method.updated" =>
        Stripe.Events.V2MoneyManagementPayoutMethodUpdatedEvent,
      "v2.money_management.received_credit.available" =>
        Stripe.Events.V2MoneyManagementReceivedCreditAvailableEvent,
      "v2.money_management.received_credit.failed" =>
        Stripe.Events.V2MoneyManagementReceivedCreditFailedEvent,
      "v2.money_management.received_credit.returned" =>
        Stripe.Events.V2MoneyManagementReceivedCreditReturnedEvent,
      "v2.money_management.received_credit.succeeded" =>
        Stripe.Events.V2MoneyManagementReceivedCreditSucceededEvent,
      "v2.money_management.recipient_verification.created" =>
        Stripe.Events.V2MoneyManagementRecipientVerificationCreatedEvent,
      "v2.money_management.recipient_verification.updated" =>
        Stripe.Events.V2MoneyManagementRecipientVerificationUpdatedEvent,
      "v2.money_management.transaction.created" =>
        Stripe.Events.V2MoneyManagementTransactionCreatedEvent,
      "v2.money_management.transaction.updated" =>
        Stripe.Events.V2MoneyManagementTransactionUpdatedEvent,
      "v2.signals.account_evaluation.complete" =>
        Stripe.Events.V2SignalsAccountEvaluationCompleteEvent,
      "v2.signals.account_signal.fraudulent_merchant_ready" =>
        Stripe.Events.V2SignalsAccountSignalFraudulentMerchantReadyEvent,
      "v2.signals.account_signal.fraudulent_website_ready" =>
        Stripe.Events.V2SignalsAccountSignalFraudulentWebsiteReadyEvent
    }
  end
end
