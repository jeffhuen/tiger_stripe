# Migrating from 0.5.x to 0.6.0

In 0.6.0, every field that Stripe documents has an atom key. Before, some lists and
dictionaries had string keys. V2 events and V2 delete calls also return other structs.

Request params do not change. Neither does the Stripe API version.

## Use atom keys in lists and dictionaries

The compiler does not find old code. `entry["amount"]` returns `nil`, or raises if the
entry is now a struct. A match on `%{"amount" => amount}` no longer matches. Search your
code for the fields in the table below, then change the keys of their items.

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

A documented field that Stripe leaves out is now there with the value `nil`. Check the
value, not the key:

```elixir
# 0.5
Map.get(option, "tiers", [])
match?(%{"aba" => _}, address)

# 0.6
option.tiers || []
match?(%{aba: %{}}, address)
```

Keys that are data stay strings, and so does everything in `metadata` and in
`previous_attributes`:

```elixir
price.currency_options["eur"].unit_amount
subscription.metadata["plan"]
event.data.previous_attributes["custom_fields"]
```

The table also applies to `event.data.object` of a V1 event.

| Struct in `Stripe.Resources` | Fields |
|---|---|
| `AbaToggleSettings` | `status_details` |
| `Balance` | `available`, `connect_reserved`, `instant_available`, `pending` |
| `BalanceTransaction` | `fee_details` |
| `BankTransfer` | `financial_addresses` |
| `Billing.CreditBalanceSummary` | `balances` |
| `Checkout.Session` | `custom_fields`, `discounts`, `optional_items`, `shipping_options` |
| `Climate.Order` | `delivery_details` |
| `Climate.Product` | `current_prices_per_metric_ton` |
| `Climate.Supplier` | `locations` |
| `Coupon` | `currency_options` |
| `CreditNote` | `discount_amounts`, `pretax_credit_amounts`, `refunds`, `total_taxes` |
| `CreditNoteLineItem` | `discount_amounts`, `pretax_credit_amounts`, `taxes` |
| `FinancialConnections.Account` | `account_numbers` |
| `InboundAchToggleSettings` | `status_details` |
| `Invoice` | `custom_fields`, `customer_tax_ids`, `total_discount_amounts`, `total_pretax_credit_amounts`, `total_taxes` |
| `InvoiceItem` | `invoicing_rules` |
| `InvoiceLineItem` | `discount_amounts`, `pretax_credit_amounts`, `taxes` |
| `Issuing.Authorization` | `fraud_challenges`, `request_history` |
| `LineItem` | `discounts`, `taxes` |
| `NextActionDisplayBankTransferInstructions` | `financial_addresses` |
| `OutboundAchToggleSettings` | `status_details` |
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
| `ToggleSettings` | `status_details` |
| `Treasury.FinancialAccount` | `financial_addresses` |
| `V2.Core.AccountPerson` | `additional_addresses`, `additional_names`, `id_numbers` |
| `V2.MoneyManagement.InboundTransfer` | `transfer_history` |
| `V2.MoneyManagement.PayoutIntent` | `estimated_fees` |
| `V2.MoneyManagement.PayoutMethodsBankAccountSpec` | `countries` |

The `ToggleSettings` structs are the values of fields in
`Stripe.Resources.Treasury.FinancialAccountFeatures`.

If you store responses as JSON and read them back without
`Stripe.Deserializer.from_json/1`, that code keeps its string keys.

## Match the struct of a V2 event

A V2 event is now the struct of its type, such as
`Stripe.Events.V2CoreAccountCreatedEvent`. Fields that Stripe documents have atom keys,
such as those of `reason` and `related_object`.

| Source | 0.5 | 0.6 |
|---|---|---|
| `Stripe.Webhook.construct_event/4`, `Stripe.WebhookPlug` | a map with string keys | the struct of its type |
| `Stripe.Services.V2.Core.EventService`, `EventDestinationService.ping/4` | `Stripe.Resources.V2.Core.Event` | the struct of its type |

```elixir
# 0.5
%{"type" => "v2.core.account.created", "related_object" => %{"id" => id}} = event

# 0.6
%{type: "v2.core.account.created", related_object: %{id: id}} = event
```

Stripe does not document the content of `data` and `changes` for most types. It keeps its
string keys, such as in `event.changes.before["name"]`.

An event of a type that this version does not know is a `Stripe.Resources.V2.Core.Event`.
It replaces `Stripe.Events.UnknownEventNotification`, which is removed. Its `data` and
`changes` keep string keys.

`Stripe.Events.fetch_related_object/2` replaces the function of the same name in each event
module. Some events, such as `v1.billing.meter.no_meter_found`, are not about an object.
Their `related_object` is `nil`, and the function raises.

```elixir
# 0.5
{:ok, account} = Stripe.Events.V2CoreAccountCreatedEvent.fetch_related_object(event, client)
account["display_name"]

# 0.6
{:ok, account} = Stripe.Events.fetch_related_object(event, client)
account.display_name
```

The request now uses only the context of the event. It leaves out the `:stripe_account` and
`:stripe_context` of the client.

A V1 event stays a `Stripe.Resources.Event`.

## Expect a receipt from V2 delete calls

V2 delete calls return a `Stripe.V2.DeletedObject` with the fields `id`, `object`, and
`deleted: true`. Before, they returned the struct of the object with all fields but `id` and
`object` set to `nil`.

## Set all base URLs if you use a proxy or a mock

`FileService.create/3`, `QuoteService.pdf/4`, and `MeterEventStreamService.create_stream/3`
now send their requests to `files.stripe.com` and `meter-events.stripe.com`. Before 0.5.3,
they used `api.stripe.com`. If you set `:api_base` on the client, also set `:uploads_base`
and `:meter_events_base`.

## Remove what the compiler no longer finds

These changes give a compiler error or warning if your code is affected:

- 30 structs that no call returns are removed: `Stripe.Resources.PaymentSource`,
  `ExternalAccount`, `BalanceTransactionSource`, and those whose name starts with
  `Deleted`. To find out if an object is deleted, check for `deleted: true` on its struct,
  such as `%Stripe.Resources.Customer{deleted: true}`.
- `object_name/0` is removed from structs that are only a part of an object, such as
  `Stripe.Resources.Address`. It returned a name that Stripe never sends.
- `Stripe.Deserializer.cast/1` and `from_json/1` no longer take options. They return the
  struct of a V2 object without `api_mode: :v2`. Without that option, 0.5 returned a map
  with everything Stripe sent. A struct leaves out fields that it does not know, so do not
  replace stored JSON with the fields of the struct.

The `:api_mode` option of `Stripe.Client` is gone too. A path that starts with `/v2/` is a
V2 request. The client ignores the option, so you can remove it at any time.
