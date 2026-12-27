# tiger_stripe

Elixir SDK for the Stripe API, auto-generated from the official OpenAPI spec.

## Client pattern

Always create a client first. Every API call takes the client as the first argument.

```elixir
client = Stripe.client("sk_test_...")
{:ok, customer} = Stripe.Services.CustomerService.create(client, %{email: "jane@example.com"})
```

TigerStripe does not read library application config. Read credentials in your
own app and pass them explicitly:

```elixir
client = Stripe.client(System.fetch_env!("STRIPE_SECRET_KEY"))
client = Stripe.client("sk_test_...", stripe_account: "acct_connected", max_retries: 5)
```

Clients are plain structs — no global state, safe for concurrent use.

## Module layout

- `Stripe.Services.*Service` — one module per API resource, methods map 1:1 to endpoints
- `Stripe.Resources.*` — typed response structs with shallow `@type t`
- `Stripe.Params.*Params` — documented request parameter structs with shallow `@type t`
- `Stripe.Events.*Event` — one struct per V2 event type, which webhooks and the API return

Service modules live under `Stripe.Services`. Nested resources use packages:
`Stripe.Services.Billing.MeterService`, `Stripe.Services.Issuing.CardService`.

V2 endpoints are under `Stripe.Services.V2.*`.

## API calls

Service methods return `{:ok, struct}` or `{:error, %Stripe.Error{}}`. A few have no struct
to return: `QuoteService.pdf/4` returns `{:ok, %{"raw" => pdf}}`,
`MeterEventStreamService.create_stream/3` returns `{:ok, %{}}`, and the methods of
`OAuthService` return a URL or a map with string keys.

```elixir
case Stripe.Services.ChargeService.create(client, params) do
  {:ok, charge} -> charge
  {:error, %Stripe.Error{type: :card_error} = err} -> handle_error(err)
end
```

Method signatures: `method(client, params \\ %{}, opts \\ [])` or
`method(client, id, params \\ %{}, opts \\ [])` for resource-specific endpoints.

Per-request overrides go in opts: `stripe_account:`, `idempotency_key:`, `api_version:`.
The client sends `Stripe.ApiVersion.current/0` (the version the generated structs describe) as
`Stripe-Version` unless `api_version:` says otherwise; `api_version: nil` omits the header.

## Pagination

V1 lists return `%Stripe.ListObject{}`. Use `auto_paging_stream/2` for lazy iteration:

```elixir
{:ok, page} = Stripe.Services.CustomerService.list(client, %{"limit" => 100})
page |> Stripe.ListObject.auto_paging_stream(client) |> Enum.take(50)
```

Search results use `Stripe.SearchResult.auto_paging_stream/2`.
V2 lists use `Stripe.V2.ListObject.auto_paging_stream/2`.

Later pages repeat the first request's params and options (`stripe_account:` and so on).
The streams raise `Stripe.Error` when a later page cannot be fetched.

Nested lists work too: `Stripe.ListObject.auto_paging_stream(subscription.items, client)`.
They do not know their request, so pass options like `stripe_account:` as the third argument.

## Webhooks

`Stripe.WebhookPlug` is a Plug that verifies signatures and assigns the event.
It must go **before** `Plug.Parsers` in the endpoint (it needs the raw body).

```elixir
# endpoint.ex
plug Stripe.WebhookPlug,
  secret: {MyApp.Stripe, :webhook_secret, []},
  path: "/webhook/stripe"

plug Plug.Parsers, ...
```

The secret is explicit and may be a binary or an MFA tuple.

For manual verification without the plug:

```elixir
{:ok, event} = Stripe.Webhook.construct_event(payload, sig_header, secret)
```

## Supervision

```elixir
# lib/my_app/application.ex
children = [
  Stripe
]
```

This starts the default `Stripe.Finch` pool. If your app already starts its
own Finch pool, pass `finch: MyApp.Finch` when building the client.

## Testing

Use `Stripe.Test` for process-scoped HTTP stubs compatible with `async: true`:

```elixir
setup do
  Stripe.Test.stub(fn req -> {200, [], ~s({"id": "ch_1", "object": "charge"})} end)
  %{client: Stripe.Test.client("sk_test_123")}
end
```

The stub callback receives a `%{method, url, headers, body}` map and returns
`{status, headers, body}`. Stubs are isolated per test process and are used
only by clients built with `Stripe.Test.client/2` or
`transport: Stripe.Test.transport()`.

## String keys vs atom keys

Request params and response structs use **different key formats**:

- **Request params → string keys.** Pass `%{"amount" => 100}`, not `%{amount: 100}`.
- **Response structs → atom keys.** The deserializer converts JSON into typed Elixir structs. Access fields with atoms: `charge.amount`, `invoice_line.period.start`.

Nested objects are deserialized into atom-key maps:

```elixir
# WRONG — pattern matching with string keys on a deserialized struct
case invoice_line.period do
  %{"start" => start_unix} -> DateTime.from_unix!(start_unix)
end

# RIGHT — nested response maps have atom keys
case invoice_line.period do
  %{start: start_unix} -> DateTime.from_unix!(start_unix)
end
```

Every field that Stripe documents has an atom key, at every level. If Stripe leaves the
field out, its value is `nil`. A key stays a **string** when it is data:

- keys that Stripe does not document, such as in `metadata`, `previous_attributes`,
  `next_action.use_stripe_sdk`, and `data` of most V2 events
- a currency or country, as in `price.currency_options["eur"].unit_amount`

A field that is newer than the SDK keeps its string key in a nested map. A struct leaves it
out. The key becomes an atom in the first SDK version that knows the field, which can be a
patch release. Read such a field in a way that works with both versions:

```elixir
Map.get(item, :new_field, Map.get(item, "new_field"))
```

## Deleted objects

A deleted customer can still be retrieved: Stripe answers with `{:ok, customer}` that has
`deleted: true` and almost no other fields, not with an error. Check for it first:

```elixir
case Stripe.Services.CustomerService.retrieve(client, id) do
  {:ok, %{deleted: true}} -> :gone
  {:ok, customer} -> {:ok, customer}
  {:error, error} -> {:error, error}
end
```

The same goes for Terminal configurations, locations, and readers. Most V1 delete calls also
answer with `deleted: true`. Some return the object itself, such as an ephemeral key. V2
delete calls return a `Stripe.V2.DeletedObject` with the `id`, `object`, and `deleted: true`.

## Common mistakes

- **Forgetting the client argument.** Every service call needs a client as the first arg.
- **Using string keys on response structs.** Response data is deserialized into structs with atom keys. Use `charge.amount` or `%{start: unix}`, not `charge["amount"]` or `%{"start" => unix}`. See "String keys vs atom keys" above.
- **Using atom keys in request params.** Params maps use string keys: `%{"amount" => 100}`, not `%{amount: 100}`.
- **Placing WebhookPlug after Plug.Parsers.** The plug must come before parsers or signature verification will fail (empty body).
- **Not pattern matching on {:ok, _} / {:error, _}.** All API calls return tagged tuples.

## File uploads

Pass a map with the `path` of the file, or with its `content` and `filename`. Unlike other
params, this map needs atom keys:

```elixir
Stripe.Services.FileService.create(client, %{
  "purpose" => "dispute_evidence",
  "file" => %{path: "/path/to/file.pdf"}
})
```

## OAuth (Stripe Connect)

```elixir
url = Stripe.OAuth.authorize_url(client, %{scope: "read_write"})
{:ok, resp} = Stripe.OAuth.token(client, %{code: "ac_...", grant_type: "authorization_code"})
```
