# TigerStripe

Comprehensive Elixir SDK for the [Stripe API](https://stripe.com/docs/api),
with verified 1:1 feature parity to the official [Ruby SDK](https://github.com/stripe/stripe-ruby).

> **Note:** This is not an official Stripe SDK. Stripe does not publish a
> first-party Elixir library. This project is generated from the same
> [OpenAPI spec](https://github.com/stripe/openapi) that Stripe uses to
> build their official SDKs, follows the same service architecture, and is
> tested for 1:1 parity against the official
> [Ruby SDK](https://github.com/stripe/stripe-ruby). The goal is an
> idiomatic Elixir experience with the same API coverage.

### What's Included

The **SDK layer** provides typed resource structs, documented request params,
per-event modules, and auto-paging pagination — all generated from the spec with full
documentation. The **client layer** handles HTTP execution via Finch with
connection pooling, automatic retries, request encoding, response
deserialization, and telemetry.

Together, the full V1 + V2 API surface is covered: 230 service modules,
329 typed resource structs, 610 documented params modules, webhook signature
verification, OAuth, file uploads, streaming responses, and per-event typed
modules.

## Coming from the Ruby SDK

TigerStripe has the same API coverage as the official Ruby SDK but follows
Elixir conventions. Three things work differently:

**Service modules instead of resource methods.** Ruby calls methods on
resource classes (`Stripe::Charge.create`). Elixir uses dedicated service
modules — the same internal architecture the Ruby SDK uses, surfaced
explicitly:

```ruby
# Ruby
charge = Stripe::Charge.create({amount: 2000, currency: "usd"})
```

```elixir
# Elixir
{:ok, charge} = Stripe.Services.ChargeService.create(client, %{amount: 2000, currency: "usd"})
```

**Explicit client argument.** Ruby uses a global `Stripe.api_key`. Elixir
passes a client struct to every call — no global mutable state, safe for
concurrent use with multiple API keys or connected accounts:

```ruby
# Ruby
Stripe.api_key = "sk_test_..."
charge = Stripe::Charge.retrieve("ch_123")
```

```elixir
# Elixir
client = Stripe.client("sk_test_...")
{:ok, charge} = Stripe.Services.ChargeService.retrieve(client, "ch_123")
```

**Tuples instead of exceptions.** Ruby raises `Stripe::StripeError` on
failure. Elixir returns `{:ok, result}` / `{:error, %Stripe.Error{}}` tuples
for pattern matching:

```ruby
# Ruby
begin
  charge = Stripe::Charge.create(params)
rescue Stripe::CardError => e
  puts e.message
end
```

```elixir
# Elixir
case Stripe.Services.ChargeService.create(client, params) do
  {:ok, charge} -> charge
  {:error, %Stripe.Error{type: :card_error} = err} -> Logger.warning(err.message)
end
```

Everything else — endpoint paths, parameter names, resource fields, webhook
payloads, pagination, file uploads, OAuth — is 1:1 with the Ruby SDK.

## Installation

### With Igniter (recommended for Phoenix)

> **Beta:** The Igniter installer is new and under active testing.
> [Report issues here.](https://github.com/jeffhuen/tiger_stripe/issues)

If your project uses [Igniter](https://hex.pm/packages/igniter), one command
sets up everything — config, webhook plug, controller, and route:

```bash
mix igniter.install tiger_stripe
```

See the [Igniter Installer](guides/igniter-installer.md) guide for a detailed
walkthrough of what the installer does.

### Manual

Add `tiger_stripe` to your dependencies in `mix.exs`:

```elixir
def deps do
  [
    {:tiger_stripe, "~> 0.5.2"}
  ]
end
```

Requires Elixir 1.19+ and OTP 27+.

## Client Setup

```elixir
# lib/my_app/application.ex
children = [
  Stripe
]

# lib/my_app/stripe.ex
defmodule MyApp.Stripe do
  def client do
    Stripe.client(System.fetch_env!("STRIPE_SECRET_KEY"))
  end

  def webhook_secret do
    System.fetch_env!("STRIPE_WEBHOOK_SECRET")
  end
end
```

Client options can be passed when constructing the client:

```elixir
Stripe.client("sk_test_...",
  api_version: "2026-08-26.dahlia",  # override the default (Stripe.ApiVersion.current/0)
  client_id: "ca_...",               # OAuth client ID (Connect platforms)
  max_retries: 3,                    # default: 2
  read_timeout: 80_000               # read timeout in ms
)
```

The connection timeout is a pool setting: `{Stripe, open_timeout: 30_000}` in your
supervision tree (default: 5_000 ms).

By default the client sends the API version the SDK was generated against
(`Stripe.ApiVersion.current/0`) as the `Stripe-Version` header, so responses match the
generated structs. Pass `api_version: nil` to use your account's default version instead.

## Quick Start

```elixir
client = Stripe.client("sk_test_...")

# Create a customer
{:ok, customer} = Stripe.Services.CustomerService.create(client, %{
  email: "jane@example.com"
})

# Retrieve a payment intent
{:ok, intent} = Stripe.Services.PaymentIntentService.retrieve(client, "pi_123")

# List charges (returns a typed ListObject)
{:ok, charges} = Stripe.Services.ChargeService.list(client, %{"limit" => 10})
```

Responses are automatically deserialized into typed structs:

```elixir
customer.id        #=> "cus_abc123"
customer.email     #=> "jane@example.com"
customer.__struct__ #=> Stripe.Resources.Customer
```

Create another client for Connect or multi-key scenarios:

```elixir
client = Stripe.client("sk_test_...", stripe_account: "acct_connected")
client = Stripe.client("sk_test_other_key", max_retries: 5)
```

## Features

### SDK

- **Full API coverage** — every V1 and V2 endpoint from the OpenAPI spec, with
  dedicated service modules matching the Ruby SDK layout
- **Typed resources** — API responses are deserialized into Elixir structs
  with shallow `@type t` definitions, expandable field support, and nested cast metadata
- **Documented params** — request parameters have dedicated struct modules with
  shallow `@type t` definitions and `@typedoc` annotations sourced from the OpenAPI spec
- **Typed V2 events** — webhooks and the API return each thin event as the struct
  of its type
- **Auto-paging pagination** — lazy `Stream`-based iteration for V1 lists,
  search results, and V2 lists
- **Webhook verification** — HMAC-SHA256 signature verification with
  constant-time comparison and timestamp tolerance
- **OAuth** — `authorize_url`, `token`, and `deauthorize` for Stripe Connect
- **Documentation** — `@moduledoc`, `@doc`, `@typedoc`, `@spec`, and
  `@deprecated` on all generated modules, sourced from the OpenAPI spec

### Client

- **Finch HTTP client** — modern HTTP/2-capable client with connection pooling
  via NimblePool (replaces legacy Hackney)
- **Automatic retries** — exponential backoff with jitter, respects
  `stripe-should-retry` header, auto-generated idempotency keys for POST and DELETE
- **Request encoding** — V1 form-encoded, V2 JSON, automatic multipart for
  file uploads
- **Response deserialization** — JSON to typed structs via object type registry
- **Streaming** — chunked response streaming for large payloads and SSE
- **Telemetry** — `:telemetry` events for request lifecycle observability
- **Per-client configuration** — explicit struct with no global state, safe for
  concurrent use with multiple API keys or connected accounts
- **Test stubs** — process-scoped HTTP stubs via NimbleOwnership for
  `async: true` tests

## Guides

- [Getting Started](guides/getting-started.md) — installation, configuration, first API call, pagination, error handling
- [Igniter Installer](guides/igniter-installer.md) — one-command Phoenix setup (beta)
- [Webhooks](guides/webhooks.md) — signature verification, WebhookPlug setup, typed event modules
- [Connect & OAuth](guides/connect-and-oauth.md) — connected accounts, OAuth flow, multi-tenant patterns
- [Migrating from 0.5.x to 0.6.0](guides/migrating-0.5-to-0.6.md) — atom keys in lists and dictionaries, typed V2 events
- [Migrating from 0.3.x to 0.4.0](guides/migrating-0.3-to-0.4.md) — shallow generated resource and params types
- [Migrating from 0.2.x to 0.3.0](guides/migrating-0.2-to-0.3.md) — explicit client config, Finch supervision, and test transport changes
- [Migrating from 0.1.x to 0.2.0](guides/migrating-0.1-to-0.2.md) — breaking changes, audit commands, and upgrade patterns
- [Testing](guides/testing.md) — process-scoped HTTP stubs with `async: true` support
- [Telemetry](guides/telemetry.md) — request lifecycle events, logging, metrics

## Development

```bash
# Sync the OpenAPI spec
bash scripts/sync_openapi.sh

# Sync stripe-ruby for parity
bash scripts/sync_ruby.sh

# Generate the SDK
mix stripe.generate --clean --stats

# Verify
mix compile --warnings-as-errors
mix test
mix docs --warnings-as-errors
bash scripts/diff_ruby.sh
```

### Code Generation

The SDK is auto-generated from Stripe's unified OpenAPI spec (`spec3.sdk.json`)
via `mix stripe.generate`. The generator produces 1,651 files:

- **230 service modules** (229 generated + 1 hand-written `OAuthService`)
- **329 resource structs** with shallow `@type t`, expandable fields, and nested cast metadata
- **610 params modules** with shallow `@type t` and `@typedoc` field annotations
- **3 registries** (object types, event types, and the API version)
- **479 event files** (one struct per V2 event type, and constants)

A small set of [overrides](lib/stripe/generator/overrides.ex) handle
cases where the spec's metadata doesn't match the Ruby SDK's service layout.
Each override is documented with a reason and a reference to the corresponding
Ruby service file, enforced by tests.

### Parity Testing

Ruby SDK parity is a hard invariant. CI runs `scripts/diff_ruby.sh` to verify
1:1 service file and endpoint coverage. The test suite includes dedicated
parity assertions comparing the generated endpoint set against both the OpenAPI
spec and the Ruby SDK fixture tree.

## License

MIT License. See `LICENSE` for details.
