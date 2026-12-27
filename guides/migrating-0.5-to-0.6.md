# Migrating from 0.5.x to 0.6.0

In 0.6.0, every field that Stripe documents has an atom key. Before, some lists and
dictionaries had string keys. V2 events and V2 delete calls also return other structs.

Request params do not change. Neither does the Stripe API version.

## Use atom keys in lists and dictionaries

The compiler does not find old code: `entry["amount"]` returns `nil`, and a match on
`%{"amount" => amount}` fails at runtime. Search your code for the fields in the table
below, then change the keys of their items.

```elixir
# 0.5
Enum.map(balance.available, fn %{"amount" => amount, "currency" => currency} ->
  {currency, amount}
end)

# 0.6
Enum.map(balance.available, fn %{amount: amount, currency: currency} ->
  {currency, amount}
end)
```

This goes for everything inside the items too. An expanded object in an item is now a
struct. For example, `tax_rate` in `invoice.total_taxes` can be a
`Stripe.Resources.TaxRate`.

Keys that are data stay strings:

```elixir
price.currency_options["eur"].unit_amount
subscription.metadata["plan"]
```

| Struct in `Stripe.Resources` | Fields |
|---|---|
| `Balance` | `available`, `connect_reserved`, `instant_available`, `pending` |
| `BalanceTransaction` | `fee_details` |
| `BankTransfer` | `financial_addresses` |
| `Checkout.Session` | `custom_fields`, `discounts`, `optional_items`, `shipping_options` |
| `Climate.Order` | `delivery_details` |
| `Climate.Product` | `current_prices_per_metric_ton` |
| `Climate.Supplier` | `locations` |
| `Coupon` | `currency_options` |
| `CreditNote` | `discount_amounts`, `pretax_credit_amounts`, `refunds`, `total_taxes` |
| `CreditNoteLineItem` | `discount_amounts`, `pretax_credit_amounts`, `taxes` |
| `FinancialConnections.Account` | `account_numbers` |
| `Invoice` | `custom_fields`, `customer_tax_ids`, `total_discount_amounts`, `total_pretax_credit_amounts`, `total_taxes` |
| `InvoiceItem` | `invoicing_rules` |
| `InvoiceLineItem` | `discount_amounts`, `pretax_credit_amounts`, `taxes` |
| `Issuing.Authorization` | `fraud_challenges`, `request_history` |
| `LineItem` | `discounts`, `taxes` |
| `NextActionDisplayBankTransferInstructions` | `financial_addresses` |
| `PaymentLink` | `custom_fields`, `optional_items`, `shipping_options` |
| `Plan` | `tiers` |
| `Price` | `currency_options`, `tiers` |
| `Product` | `marketing_features` |
| `Radar.PaymentEvaluation` | `events` |
| `Reserve.Hold` | `release_details` |
| `Subscription` | `billing_schedules` |
| `SubscriptionSchedule` | `pause_schedules`, `phases` |
| `Tax.Association` | `tax_transaction_attempts` |
| `Tax.Calculation` | `tax_breakdown` |
| `Tax.CalculationLineItem` | `tax_breakdown` |
| `Terminal.DeployPlan` | `activated_rollout_stages`, `install_deploy_statuses`, `uninstall_deploy_statuses` |
| `Treasury.FinancialAccount` | `financial_addresses` |
| `V2.Core.AccountPerson` | `additional_addresses`, `additional_names`, `id_numbers` |
| `V2.MoneyManagement.InboundTransfer` | `transfer_history` |
| `V2.MoneyManagement.PayoutIntent` | `estimated_fees` |
| `V2.MoneyManagement.PayoutMethodsBankAccountSpec` | `countries` |

If you store responses as JSON and read them back without
`Stripe.Deserializer.from_json/1`, that code keeps its string keys.

## Match the struct of a V2 event

A V2 event is now the struct of its type, such as
`Stripe.Events.V2CoreAccountCreatedEvent`. Its `data`, `changes`, `reason`, and
`related_object` have atom keys.

| Source | 0.5 | 0.6 |
|---|---|---|
| `Stripe.Webhook.construct_event/4`, `Stripe.WebhookPlug` | a map with string keys | the struct of its type |
| `Stripe.Services.V2.Core.EventService` | `Stripe.Resources.V2.Core.Event` | the struct of its type |

```elixir
# 0.5
%{"type" => "v2.core.account.created", "related_object" => %{"id" => id}} = event

# 0.6
%{type: "v2.core.account.created", related_object: %{id: id}} = event
```

An event of a type that this version does not know is a `Stripe.Resources.V2.Core.Event`.
Its `data` keeps string keys. It replaces `Stripe.Events.UnknownEventNotification`, which
is removed.

V1 events, whose `object` is `"event"`, do not change.

## Expect a receipt from V2 delete calls

V2 delete calls return a `Stripe.V2.DeletedObject` with the fields `id` and `object`.
Before, they returned the struct of the object with all other fields `nil`.

## Stop calling `object_name/0` on parts of an object

`object_name/0` is removed from 171 structs that are only a part of an object, such as
`Stripe.Resources.Address`. It returned a name that Stripe never sends. The compiler warns
about calls to it.
