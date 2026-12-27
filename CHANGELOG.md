# Changelog

All notable changes to this project are documented in this file.

The format is based on [Common Changelog](https://common-changelog.org/).

## [0.6.0] - 2026-12-27

_If you are upgrading, see [Migrating from 0.5.x to 0.6.0](guides/migrating-0.5-to-0.6.md)._

### Changed

- **Breaking:** Use atom keys in the items of lists and dictionaries, such as `balance.available`, `invoice.total_taxes`, and `price.currency_options["eur"]`. Every field that Stripe documents now has an atom key. An expanded object in them is now a struct.
- **Breaking:** Return each V2 event as the struct of its type, such as `Stripe.Events.V2CoreAccountCreatedEvent`. Previously `Stripe.Webhook.construct_event/4` and `Stripe.WebhookPlug` returned a map with string keys, and `Stripe.Services.V2.Core.EventService` and `EventDestinationService.ping/4` a `Stripe.Resources.V2.Core.Event`.
- **Breaking:** Return a `Stripe.V2.DeletedObject` from V2 delete calls. It has the `id`, the `object`, and `deleted: true`. Previously they returned the struct of the object with all other fields empty.
- **Breaking:** Replace `fetch_related_object/2` of each event module with `Stripe.Events.fetch_related_object/2`, which works for every V2 event that is about an object.

### Removed

- **Breaking:** Remove the `:api_mode` option. The path of a request decides if it is a V2 request, and `Stripe.Deserializer.cast/1` and `from_json/1` recognize V2 objects by their name.
- **Breaking:** Remove `Stripe.Events.UnknownEventNotification`. A V2 event of an unknown type is a `Stripe.Resources.V2.Core.Event`.
- **Breaking:** Remove 30 structs that no call returns: `Stripe.Resources.PaymentSource`, `ExternalAccount`, `BalanceTransactionSource`, and those whose name starts with `Deleted`. A deleted customer is a `Stripe.Resources.Customer` with `deleted: true`.
- **Breaking:** Remove `object_name/0` from structs that are only a part of an object, such as `Stripe.Resources.Address`. It returned a name that Stripe never sends.

### Fixed

- Fetch the related object of an event in the account of the event. Previously the request used the `:stripe_account` and `:stripe_context` of the client, so it could return the object of another account.
- Return a struct for a related object of the V2 API. Previously it was a map with string keys.

## [0.5.3] - 2026-12-27

### Fixed

- Send file uploads, quote PDFs, and meter event streams to the servers that Stripe has for them, `files.stripe.com` and `meter-events.stripe.com`. Previously `FileService.create/3`, `QuoteService.pdf/4`, and `MeterEventStreamService.create_stream/3` sent them to `api.stripe.com`. If you set `:api_base` on the client, also set `:uploads_base` and `:meter_events_base`.
- Compare the decoded params of two list pages to find a page that leads back to itself. Previously a `?` in a value or a repeated param could make two different pages look the same.
- Correct the examples for file uploads in the docs. They used a struct that does not exist. Pass `%{path: path}`.

## [0.5.2] - 2026-12-27

### Changed

- Generate the same files on every Erlang/OTP version. Where several Stripe types share a struct, the version decided which of them the struct was made from.

### Fixed

- Keep the contents of `charge.source`, `customer.sources`, `account.external_accounts`, and the `source` of `Stripe.Resources.StripeError`, such as `payment_intent.last_payment_error.source` and `setup_intent.last_setup_error.source`. They can hold several types and were cast to an empty `Stripe.Resources.PaymentSource` or `Stripe.Resources.ExternalAccount`, so the card or bank account was lost. They are now cast to `Stripe.Resources.Card`, `BankAccount`, `Account`, or `Source`, as the data says. A type that the SDK does not know stays a map with string keys.
- Add `deleted` to the structs of objects that Stripe returns with `deleted: true`, such as `Stripe.Resources.Customer`. Previously a deleted customer looked like a normal one with empty fields.
- Add `data` and `related_object` to `Stripe.Resources.V2.Core.Event`. Previously both were lost when an event was retrieved or listed.
- Add the missing fields to structs that several Stripe types share, such as `Stripe.Resources.UsBankAccount`, `CardPresent`, and `AcssDebit`. Each struct had the fields of only one of its types, so the others lost data. This affected mandates, setup attempts, payment records, sources, and Treasury transfers and payments.
- Keep free-form data as Stripe sent it, such as `metadata`, the `payload` of meter events, `previous_attributes`, and `next_action.use_stripe_sdk`. If the map, or a map inside it, had a key `object` with the name of a Stripe type, it could be cast to that type and lose its other keys.
- Return only the currencies in `currency_options` of `Stripe.Resources.Price` and `Coupon`. The map also had the names of the option fields as keys, with `nil` values. The same goes for `current_prices_per_metric_ton` of `Stripe.Resources.Climate.Product` and `countries` of `Stripe.Resources.V2.MoneyManagement.PayoutMethodsBankAccountSpec`.
- Add `next_page_token` to `Stripe.ListObject`, and `previous_page_url` and `object` to `Stripe.V2.ListObject`.
- Raise `Stripe.Error` from the `auto_paging_stream` functions of `Stripe.ListObject` and `Stripe.SearchResult` when a page has no `has_more`, or a value other than `true` or `false`. Previously the stream ended as if the list were complete. A test stub for a list now needs `has_more`.
- Raise `Stripe.Error` from the `auto_paging_stream` functions when a page leads back to itself, instead of requesting it without end.

## [0.5.1] - 2026-12-27

### Changed

- Sync OpenAPI spec to v2608 and stripe-ruby parity fixture to v22.0.0. The API version moves from `2026-10-28.endive` to `2026-12-16.endive`.
- Refresh generated V1 + V2 coverage to 230 service modules, 359 resource structs, 610 params modules, and 480 event files. No service, function, or struct field was removed.
- Add Terminal deploy services (`Stripe.Services.Terminal.DeployPlanService`, `DeviceAssetService`, `DeviceAssetVersionService`, `DeviceDeployGroupService`), `Stripe.Services.V2.Core.ClaimableSandboxService`, the V2 signals services (`Stripe.Services.V2.SignalsService`, `V2.Signals.AccountActivityService`, `AccountEvaluationService`, `AccountSignalService`), and `reject` and `unreject` on `Stripe.Services.V2.Core.AccountService`.
- `Stripe.Error` is now an exception and can be raised.
- Retry every 5xx response, including 502 and 504. `Stripe.Error.retryable?/1` now follows the same rule as the client and returns true for every 429.
- Fetch each page only when an auto-paging stream reaches it, instead of one page ahead.
- Accept lists nested in another object in `Stripe.ListObject.auto_paging_stream/3`, such as `subscription.items`.
- Accept `:open_timeout` on the default pool: `{Stripe, open_timeout: 30_000}` in your supervision tree. The client option of the same name never had an effect and is now documented that way. The connection timeout stays at Finch's default of 5 seconds unless you set it.

### Fixed

- Raise `Stripe.Error` from the `auto_paging_stream` functions of `Stripe.ListObject`, `Stripe.SearchResult`, and `Stripe.V2.ListObject` when a later page cannot be fetched, or when Stripe reports more items but gives no way to continue. Previously the stream ended as if the list were complete. Code that must survive a failed page now has to rescue the error.
- Keep the original params (filters, `limit`, `expand`, search `query`) on later pages when auto-paging, and merge `opts[:params]` over them. Previously later pages sent only the cursor, so filters were lost.
- Keep the request options (`:stripe_account`, `:stripe_context`, `:api_version`) on later pages when auto-paging. Previously later pages of a connected account's list were requested from the platform account. The list structs have a new `:request_opts` field that holds the params and options.
- Merge params into a path that already has a query, such as the `url` of `subscription.items`, instead of sending an invalid URL with two `?`.
- Generate an idempotency key for V1 POST and DELETE requests when `:max_retries` is above 0, and reuse it on each retry, matching stripe-ruby. Previously a V1 POST that timed out was sent again without a key and could create a second object.
- Walk a list requested with `ending_before` backwards when auto-paging, matching stripe-ruby.
- Name the helper module `MyApp.Stripe` in `mix tiger_stripe.install`, as the guide says. The installer created `MyApp.Application.Stripe`.
- Verify webhooks in `Stripe.WebhookPlug` for every spelling of the path that a router matches, such as `/webhook/stripe/` and `/webhook/%73tripe`. Previously such a request skipped verification and still reached the controller, without `conn.assigns.stripe_event`.
- Raise instead of sending the API key when a page URL points to a host other than the client's `:api_base`.
- Hide the API key when a `Stripe.Client` is inspected.
- Respond with 408, 413, or 400 in `Stripe.WebhookPlug` when the request body cannot be read, instead of raising `WithClauseError`.
- Return false from `Stripe.Error.retryable?/1` for errors without an HTTP status, such as a webhook signature mismatch.

## [0.5.0] - 2026-11-17

### Changed

- **Breaking:** `Stripe.Client` now sends the API version the SDK was generated against (`Stripe.ApiVersion.current/0`) as the `Stripe-Version` header by default, matching stripe-ruby. Previously no header was sent and requests used the account's default API version. Pass `api_version: nil` to the client or to a request to keep the old behavior.
- Sync OpenAPI spec to v2600 and stripe-ruby parity fixture to v21.0.0. The API version moves from `2026-08-26.dahlia` to `2026-10-28.endive`.
- Refresh generated V1 + V2 coverage to 221 service modules, 347 resource structs, 581 params modules, and 328 event files.
- Add `Stripe.ApiVersion.current/0`, generated from the OpenAPI spec's `info.version`.
- Add V2 core vault services (`Stripe.Services.V2.Core.VaultService`) and V2 test helper services (`Stripe.Services.V2.TestHelperService`, `V2.TestHelpers.MoneyManagementService`, `V2.MoneyManagement.TestHelpersService`, `V2.MoneyManagement.TestHelpers.FinancialAddressService`), matching the stripe-ruby layout.
- **Breaking:** `Stripe.Resources.AadeData` is no longer generated.
- Params modules no longer list `payment_method_types` (PaymentIntent create/confirm/update, SetupIntent create, Checkout Session create) or `payto` (PaymentMethod update), following the spec.

## [0.4.1] - 2026-09-22

### Changed

- Sync OpenAPI spec to v2512 (API version `2026-08-26.dahlia`) and stripe-ruby parity fixture to v19.6.2.
- Refresh generated V1 + V2 coverage to 194 service modules, 324 resource structs, 532 params modules, and 26 event files.
- Add `Stripe.Services.Billing.FeedbackOptionService` (create, retrieve, update, list, deactivate) with `Stripe.Resources.Billing.FeedbackOption` and request params.
- Add `Stripe.Services.AccountService.unreject/3-4` and `Stripe.Services.PaymentRecordService.list/2-3` with request params.
- Add `Stripe.Resources.AadeData`, `Stripe.Resources.Sequra`, and `Stripe.Resources.FinancialConnections.Authorization` response structs.
- Sync OpenAPI spec to v2515. The API version stays `2026-08-26.dahlia`.
- Refresh bank-debit and wallet resource shapes in v2515: ACSS, AuBecs, Bacs, SEPA, Bancontact, Kakao/Naver Pay, KrCard, Revolut Pay, Scalapay, US bank account.

## [0.4.0] - 2026-07-03

### Changed

- Sync OpenAPI spec to v2341 (API version `2026-06-24.dahlia`) and stripe-ruby parity fixture to v19.3.0.
- Refresh generated V1 + V2 coverage to 193 service modules, 320 resource structs, 525 params modules, and 26 event files.
- Add Dahlia v2 commerce product catalog import services and events, matching the stripe-ruby `v2/commerce/product_catalog` namespace layout.
- **Breaking:** flatten generated resource and params public types. `Stripe.Resources.*.t()` and `Stripe.Params.*Params.t()` remain, but now expand to `%__MODULE__{}` instead of recursive field maps.
- **Breaking:** remove generated nested helper type aliases from resource and params modules, such as `Stripe.Resources.Invoice.lines()` and `Stripe.Params.PaymentIntentCreateParams.payment_method_data()`.
- Preserve generated `@moduledoc`, top-level `@typedoc`, `defstruct`, service `@spec`s, `object_name/0`, `expandable_fields/0`, and resource `__nested_fields__/0` deserialization metadata.
- Reduce Dialyzer and compile-time analysis load from recursive generated typespec graphs while keeping runtime response casting unchanged.

### Added

- Add a migration guide: [`guides/migrating-0.3-to-0.4.md`](guides/migrating-0.3-to-0.4.md).

### Fixed

- Include the generator's `:rustyjson` dependency in the Dialyzer PLT config so `mix dialyzer` can analyze the local generator modules.
- Pin the stripe-mock integration service in CI to `stripe/stripe-mock:v0.201.0`, matching the Dahlia-era generated API surface.

## [0.3.0] - 2026-05-22

### Changed

- **Breaking:** remove library application configuration as public API. `Stripe.client/0` no longer reads `config :tiger_stripe`; construct clients with `Stripe.client(api_key)` or read credentials from your own application before calling TigerStripe.
- **Breaking:** stop auto-starting `Stripe.Finch`. Add `Stripe` to your application's supervision tree, or pass `finch: MyApp.Finch` when using an existing Finch pool.
- **Breaking:** move test stubbing to an explicit client transport. Tests that use `Stripe.Test.stub/1` should construct clients with `Stripe.Test.client/2` or pass `transport: Stripe.Test.transport()`.
- Compute `uname` once at compile time for the client user-agent instead of shelling out on every request.
- Generate concrete service success specs from each operation's actual response object — e.g. `Stripe.Resources.PaymentMethod.t()`, `Stripe.ListObject.t()`, `Stripe.SearchResult.t()` — instead of `term()`. Operations with a polymorphic union or non-JSON response keep `term()`.
- Update the Igniter installer to generate an application-owned Stripe wrapper module and add the default Finch pool to the supervision tree.

### Added

- Add a migration guide: [`guides/migrating-0.2-to-0.3.md`](guides/migrating-0.2-to-0.3.md).

### Fixed

- Return `{:error, %Stripe.Error{}}` for malformed webhook signature timestamps instead of raising on hostile input.

## [0.2.0] - 2026-04-25

### Changed

- **Breaking:** remove generated child modules for nested Stripe response, params, and event data shapes. Top-level resources, params, services, and event modules remain public; nested shapes are now local `@type` aliases and deserialize to atom-key maps.
- **Breaking:** replace generated `__inner_types__/0` metadata with internal `__nested_fields__/0` metadata used by the deserializer.
- **Breaking:** remove stale preview resources that are no longer emitted by the current vendored Stripe OpenAPI spec and Ruby SDK fixture: `Stripe.Resources.Reserve.Hold`, `Stripe.Resources.Reserve.Plan`, `Stripe.Resources.Reserve.Release`, `Stripe.Resources.UPI`, `Stripe.Resources.UPIHandleRedirectOrDisplayQrCode`, and `Stripe.Resources.UPIQRCode`.
- Reduce the generated public module surface so clean compiles in consuming apps do not pay for thousands of nested JSON-shape modules.
- Preserve top-level resource structs and recursively cast known nested response shapes to atom-key maps while preserving unknown Stripe fields as string keys.

### Added

- Add a migration guide: [`guides/migrating-0.1-to-0.2.md`](guides/migrating-0.1-to-0.2.md).

## [0.1.11] - 2026-04-16

### Added

- Add `Stripe.Resources.Reserve.Hold`, `Stripe.Resources.Reserve.Plan`, and `Stripe.Resources.Reserve.Release` resources, plus their event types (`reserve.hold.created`, `reserve.hold.updated`, `reserve.plan.created`, `reserve.plan.disabled`, `reserve.plan.expired`, `reserve.plan.updated`, `reserve.release.created`)
- Add `Stripe.Resources.UPI`, `Stripe.Resources.UPIHandleRedirectOrDisplayQrCode`, and `Stripe.Resources.UPIQRCode` resources

### Changed

- Sync OpenAPI spec to v2239 — field and parameter updates across V1 and V2 APIs (229 files, +2117/-466)

## [0.1.10] - 2026-03-03

### Changed

- Sync OpenAPI spec to v2186 (API version `2026-01-28.clover`) — spec content unchanged from v2169, no generated code differences

## [0.1.9] - 2026-02-17

### Changed

- Exclude code generator and `mix stripe.generate` task from hex package — the package is regenerated weekly from the latest Stripe OpenAPI spec, so end users only need the generated output; contributors who need immediate regeneration can use `mix stripe.generate` from the repo. This also drops the `rustyjson` transitive dependency

## [0.1.8] - 2026-02-16

### Changed

- Bump RustyJSON to 0.3.9
- Eliminate dynamic atom creation in code generator to follow Elixir best practices

### Fixed

- Fix generated typespecs for deeply nested parameter modules — previously only first-level children were emitted, leaving ~960 Dialyzer warnings for missing types
- Normalize error returns in `WebhookPlug` so the `with` chain handles a single consistent shape

## [0.1.7] - 2026-02-12

### Fixed

- Fix generator to produce strongly typed maps for `additionalProperties` fields (e.g., `Price.currency_options` now resolves to `%{String.t() => CurrencyOptions.t()}` instead of `map()`)
- Fix parameter generator to produce strongly typed maps for nested request parameters (e.g. `Coupon.create` `currency_options` now resolves to `%{String.t() => CurrencyOptions.t()}` instead of `map()`)
- Fix generator to support `oneOf` unions (polymorphism), enabling future support for disjoint types in V2 events

## [0.1.6] - 2026-02-11

### Fixed

- Remove dead `resolve_params_class/1` override lookup — `params_overrides()` is empty, so the pattern match was flagged as unreachable by both Dialyzer and Elixir's type checker ([d07dbf5])

## [0.1.5] - 2026-02-11

### Fixed

- Add missing `:context` field to all thin event structs — `fetch_related_object/2` references `Map.get(event, :context)` but the field was absent from the generated struct, producing 18 compiler warnings on Elixir 1.18+ and silently dropping authentication context ([0305b53])

## [0.1.4] - 2026-02-11

### Fixed

- Fix inner type deserialization for modules not yet loaded by the BEAM — `function_exported?/3` does not trigger auto-loading, so `__inner_types__` was silently skipped for nested structs like `InvoiceLineItem.Parent.SubscriptionItemDetails`, returning raw string-keyed maps instead of typed structs ([`Code.ensure_loaded!/1`](https://hexdocs.pm/elixir/Code.html#ensure_loaded!/1) is now called before the check)

## [0.1.3] - 2026-02-10

*Typespecs across all 307 resource modules now reference actual struct types instead of `map()`, improving Dialyzer coverage, IDE autocomplete, and LLM-generated code accuracy.*

### Changed

- Generate precise typespecs for resource structs — inner types now show `Period.t()` instead of `map()`, cross-resource refs resolve to `Stripe.Resources.Invoice.t()` ([9c2c859])
- Document string-key vs atom-key convention in `usage-rules.md` — request params use string keys, response structs use atom keys ([9c2c859])

### Fixed

- Fix 36 expandable fields typed as `map()` instead of `String.t() | Resource.t()` — unions like `anyOf: [string, customer, deleted_customer]` now resolve correctly ([9c2c859])

## [0.1.2] - 2026-02-10

### Added

- Add `Stripe.Deserializer.from_json/1` for decoding JSON strings into typed structs ([b0b2acf])
- Add 500 typed inner modules for nested API objects (e.g. `Charge.BillingDetails`, `Price.Recurring`, `InvoiceLineItem.Period`) replacing untyped `map()` ([a81f7bf])
- Add field override mechanism for API fields missing from the OpenAPI spec ([a81f7bf])
- Add integration test suite against stripe-mock for field coverage validation ([a81f7bf])

### Fixed

- Fix `Charge.invoice` returning `nil` — field was absent from generated struct because the OpenAPI spec omits it ([a81f7bf])
- Fix nested object deserialization losing type information — inner types now recurse through `__inner_types__` at all nesting depths ([a81f7bf])

## [0.1.1] - 2025-02-07

### Fixed

- Fix `event.data` deserialization: `Webhook.construct_event/4` now returns `event.data` as a typed `%EventData{}` struct instead of a raw string-keyed map ([1d30ea8])

## [0.1.0] - 2025-02-06

*Initial release.*

### Added

- Add full V1 + V2 API coverage (561 endpoints across 190 service modules)
- Add typed Elixir structs for 307 resource types with inner type deserialization
- Add auto-paging pagination for V1 lists, search results, and V2 lists
- Add webhook signature verification via `Webhook.construct_event/4`
- Add `WebhookPlug` for Plug/Phoenix integration
- Add OAuth support (`authorize_url`, `token`, `deauthorize`)
- Add multipart file uploads and streaming response support
- Add per-event typed modules (21 event types with nested data structs)
- Add process-scoped test stubs via `Stripe.Test`
- Add retry with exponential backoff, jitter, and idempotency keys
- Add telemetry events for request lifecycle observability
- Add Finch HTTP client with connection pooling (Mint + NimblePool)

[0.6.0]: https://github.com/jeffhuen/tiger_stripe/compare/v0.5.3...v0.6.0
[0.5.3]: https://github.com/jeffhuen/tiger_stripe/compare/v0.5.2...v0.5.3
[0.5.2]: https://github.com/jeffhuen/tiger_stripe/compare/v0.5.1...v0.5.2
[0.5.1]: https://github.com/jeffhuen/tiger_stripe/compare/v0.5.0...v0.5.1
[0.5.0]: https://github.com/jeffhuen/tiger_stripe/compare/v0.4.1...v0.5.0
[0.4.1]: https://github.com/jeffhuen/tiger_stripe/compare/v0.4.0...v0.4.1
[0.4.0]: https://github.com/jeffhuen/tiger_stripe/compare/v0.3.0...v0.4.0
[0.3.0]: https://github.com/jeffhuen/tiger_stripe/compare/v0.2.0...v0.3.0
[0.2.0]: https://github.com/jeffhuen/tiger_stripe/compare/v0.1.11...v0.2.0
[0.1.11]: https://github.com/jeffhuen/tiger_stripe/compare/v0.1.10...v0.1.11
[0.1.10]: https://github.com/jeffhuen/tiger_stripe/compare/v0.1.9...v0.1.10
[0.1.9]: https://github.com/jeffhuen/tiger_stripe/compare/v0.1.8...v0.1.9
[0.1.8]: https://github.com/jeffhuen/tiger_stripe/compare/v0.1.7...v0.1.8
[0.1.7]: https://github.com/jeffhuen/tiger_stripe/compare/v0.1.6...v0.1.7
[0.1.6]: https://github.com/jeffhuen/tiger_stripe/compare/v0.1.5...v0.1.6
[0.1.5]: https://github.com/jeffhuen/tiger_stripe/compare/v0.1.4...v0.1.5
[d07dbf5]: https://github.com/jeffhuen/tiger_stripe/commit/d07dbf5
[0.1.4]: https://github.com/jeffhuen/tiger_stripe/compare/v0.1.3...v0.1.4
[0305b53]: https://github.com/jeffhuen/tiger_stripe/commit/0305b53
[0.1.3]: https://github.com/jeffhuen/tiger_stripe/compare/v0.1.2...v0.1.3
[0.1.2]: https://github.com/jeffhuen/tiger_stripe/compare/v0.1.1...v0.1.2
[0.1.1]: https://github.com/jeffhuen/tiger_stripe/compare/v0.1.0...v0.1.1
[0.1.0]: https://github.com/jeffhuen/tiger_stripe/releases/tag/v0.1.0
[9c2c859]: https://github.com/jeffhuen/tiger_stripe/commit/9c2c859
[b0b2acf]: https://github.com/jeffhuen/tiger_stripe/commit/b0b2acf
[a81f7bf]: https://github.com/jeffhuen/tiger_stripe/commit/a81f7bf
[1d30ea8]: https://github.com/jeffhuen/tiger_stripe/commit/1d30ea8
