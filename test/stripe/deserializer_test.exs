defmodule Stripe.DeserializerTest do
  use ExUnit.Case, async: true

  alias Stripe.Deserializer

  describe "cast/2 basic objects" do
    test "casts a known object type to struct" do
      data = %{
        "object" => "charge",
        "id" => "ch_123",
        "amount" => 2000,
        "currency" => "usd",
        "captured" => true
      }

      result = Deserializer.cast(data)
      assert %Stripe.Resources.Charge{} = result
      assert result.id == "ch_123"
      assert result.amount == 2000
      assert result.currency == "usd"
      assert result.captured == true
      assert result.object == "charge"
    end

    test "returns raw map for unknown object type" do
      data = %{"object" => "unknown_thing", "id" => "x_123"}
      assert Deserializer.cast(data) == data
    end

    test "returns raw map when no object key" do
      data = %{"id" => "something", "ok" => true}
      assert Deserializer.cast(data) == data
    end

    test "nil fields remain nil" do
      data = %{"object" => "charge", "id" => "ch_123", "description" => nil}
      result = Deserializer.cast(data)
      assert %Stripe.Resources.Charge{} = result
      assert result.description == nil
    end

    test "extra JSON keys not in struct are ignored" do
      data = %{"object" => "charge", "id" => "ch_123", "nonexistent_field" => "ignored"}
      result = Deserializer.cast(data)
      assert %Stripe.Resources.Charge{} = result
      assert result.id == "ch_123"
      refute Map.has_key?(result, :nonexistent_field)
    end
  end

  # DeserializerSpecTest covers every field. These show the cases callers meet.
  describe "cast/2 objects that several Stripe schemas describe" do
    test "a union field is cast to the type that the data names" do
      card = %{"object" => "card", "id" => "card_1", "last4" => "4242"}
      bank = %{"object" => "bank_account", "id" => "ba_1", "last4" => "6789"}

      charge = Deserializer.cast(%{"object" => "charge", "id" => "ch_1", "source" => card})
      assert %Stripe.Resources.Card{id: "card_1", last4: "4242"} = charge.source

      list = %{"object" => "list", "data" => [card, bank], "has_more" => false}

      customer = Deserializer.cast(%{"object" => "customer", "id" => "cus_1", "sources" => list})

      assert [%Stripe.Resources.Card{last4: "4242"}, %Stripe.Resources.BankAccount{last4: "6789"}] =
               customer.sources.data

      account =
        Deserializer.cast(%{"object" => "account", "id" => "acct_1", "external_accounts" => list})

      assert [%Stripe.Resources.Card{}, %Stripe.Resources.BankAccount{}] =
               account.external_accounts.data
    end

    test "a union member that the SDK does not know stays as Stripe sent it" do
      unknown = %{"object" => "crypto_wallet", "id" => "cw_1", "last4" => "0001"}
      card = %{"object" => "card", "id" => "card_1"}
      list = %{"object" => "list", "data" => [card, unknown], "has_more" => false}

      charge = Deserializer.cast(%{"object" => "charge", "id" => "ch_1", "source" => unknown})
      customer = Deserializer.cast(%{"object" => "customer", "id" => "cus_1", "sources" => list})

      assert charge.source == unknown
      assert [%Stripe.Resources.Card{}, ^unknown] = customer.sources.data
    end

    test "keys that a user chose are never read as a Stripe type" do
      for object <- ["customer", "list", "card"] do
        chosen = %{"object" => object, "data" => "x", "order_id" => "o_9", "last4" => "1234"}

        customer = Deserializer.cast(%{"object" => "customer", "metadata" => chosen})
        v1_event = Deserializer.cast(%{"object" => "billing.meter_event", "payload" => chosen})

        v2_event =
          Deserializer.cast(%{"object" => "v2.billing.meter_event", "payload" => chosen},
            api_mode: :v2
          )

        assert customer.metadata == chosen
        assert v1_event.payload == chosen
        assert v2_event.payload == chosen
      end
    end

    test "a dictionary keeps its own keys and casts the values" do
      dictionary = %{
        "a" => %{"amount" => 1000},
        "b" => %{"amount" => 900, "object" => "customer"}
      }

      for {object, field, api_mode} <- [
            {"price", :currency_options, :v1},
            {"coupon", :currency_options, :v1},
            {"climate.product", :current_prices_per_metric_ton, :v1},
            {"v2.money_management.payout_methods_bank_account_spec", :countries, :v2}
          ] do
        data = %{"object" => object, to_string(field) => dictionary}
        resource = Deserializer.cast(data, api_mode: api_mode)

        assert %{"a" => %{"amount" => 1000}, "b" => %{"amount" => 900, "object" => "customer"}} =
                 Map.fetch!(resource, field)

        assert map_size(Map.fetch!(resource, field)) == 2
      end

      options = %{"eur" => %{"unit_amount" => 900}}
      price = Deserializer.cast(%{"object" => "price", "currency_options" => options})
      assert price.currency_options["eur"].unit_amount == 900
    end

    test "the items of a list have atom keys, and Stripe objects in them have their struct" do
      schedule =
        Deserializer.cast(%{
          "object" => "subscription_schedule",
          "phases" => [
            %{
              "start_date" => 1,
              "metadata" => %{"plan" => "pro"},
              "default_payment_method" => %{"object" => "payment_method", "id" => "pm_1"}
            }
          ]
        })

      assert [%{start_date: 1, metadata: %{"plan" => "pro"}} = phase] = schedule.phases
      assert %Stripe.Resources.PaymentMethod{id: "pm_1"} = phase.default_payment_method
    end

    test "a snapshot event casts the object in its data" do
      event =
        Deserializer.cast(%{
          "object" => "event",
          "data" => %{
            "object" => %{"object" => "charge", "id" => "ch_1", "amount" => 100},
            "previous_attributes" => %{"amount" => 50}
          }
        })

      assert %Stripe.Resources.Charge{id: "ch_1", amount: 100} = event.data.object
      assert event.data.previous_attributes == %{"amount" => 50}
    end

    test "a deleted object keeps its deleted flag" do
      deleted = %{"object" => "customer", "id" => "cus_1", "deleted" => true}

      assert %Stripe.Resources.Customer{id: "cus_1", deleted: true} = Deserializer.cast(deleted)

      assert %Stripe.Resources.Customer{deleted: nil} =
               Deserializer.cast(%{"object" => "customer", "id" => "cus_2"})
    end

    test "types that share a struct keep all their fields" do
      mandate =
        Deserializer.cast(%{
          "object" => "mandate",
          "id" => "mandate_1",
          "payment_method_details" => %{"us_bank_account" => %{"collection_method" => "paper"}}
        })

      payment =
        Deserializer.cast(%{
          "object" => "treasury.outbound_payment",
          "id" => "obp_1",
          "destination_payment_method_details" => %{
            "us_bank_account" => %{"account_type" => "checking", "last4" => "6789"}
          }
        })

      assert mandate.payment_method_details.us_bank_account.collection_method == "paper"

      assert %{account_type: "checking", last4: "6789"} =
               payment.destination_payment_method_details.us_bank_account
    end

    test "a V2 event of an unknown type keeps its data as Stripe sent it" do
      data = %{
        "object" => "billing.meter",
        "reason" => %{"error_count" => 3, "object" => "customer"}
      }

      event =
        Deserializer.cast(%{
          "object" => "v2.core.event",
          "type" => "v2.core.something_new",
          "data" => data
        })

      assert %Stripe.Resources.V2.Core.Event{type: "v2.core.something_new", data: ^data} = event
    end
  end

  describe "cast/2 list wrappers" do
    test "casts V1 list object with deserialized items" do
      data = %{
        "object" => "list",
        "data" => [
          %{"object" => "charge", "id" => "ch_1", "amount" => 100},
          %{"object" => "charge", "id" => "ch_2", "amount" => 200}
        ],
        "has_more" => true,
        "url" => "/v1/charges"
      }

      result = Deserializer.cast(data)
      assert %Stripe.ListObject{} = result
      assert result.object == "list"
      assert result.has_more == true
      assert result.url == "/v1/charges"
      assert [_, _] = result.data
      assert %Stripe.Resources.Charge{id: "ch_1"} = hd(result.data)
    end

    test "casts V1 search result with deserialized items" do
      data = %{
        "object" => "search_result",
        "data" => [
          %{"object" => "charge", "id" => "ch_1"}
        ],
        "has_more" => false,
        "url" => "/v1/charges/search",
        "next_page" => "page_2",
        "total_count" => 42
      }

      result = Deserializer.cast(data)
      assert %Stripe.SearchResult{} = result
      assert result.has_more == false
      assert result.next_page == "page_2"
      assert result.total_count == 42
      assert %Stripe.Resources.Charge{id: "ch_1"} = hd(result.data)
    end

    test "casts V2 list object with deserialized items" do
      data = %{
        "data" => [
          %{
            "object" => "v2.billing.meter_event",
            "event_name" => "api_calls",
            "identifier" => "id_1"
          }
        ],
        "next_page_url" => "https://api.stripe.com/v2/billing/meter_events?page=2"
      }

      result = Deserializer.cast(data, api_mode: :v2)
      assert %Stripe.V2.ListObject{} = result
      assert result.next_page_url == "https://api.stripe.com/v2/billing/meter_events?page=2"
      assert [_] = result.data
      assert %Stripe.Resources.V2.Billing.MeterEvent{} = hd(result.data)
    end
  end

  describe "cast/2 nested shapes" do
    test "casts known nested resource shapes to atom-key maps" do
      data = %{
        "object" => "charge",
        "id" => "ch_123",
        "billing_details" => %{
          "email" => "buyer@example.com",
          "name" => "Buyer",
          "private_preview_field" => "kept"
        }
      }

      result = Deserializer.cast(data)

      assert %Stripe.Resources.Charge{} = result
      assert %{email: "buyer@example.com", name: "Buyer"} = result.billing_details
      assert result.billing_details["private_preview_field"] == "kept"
    end

    test "casts embedded list nested shape (Charge refunds)" do
      data = %{
        "object" => "charge",
        "id" => "ch_123",
        "refunds" => %{
          "object" => "list",
          "data" => [
            %{"object" => "refund", "id" => "re_1", "amount" => 500},
            %{"object" => "refund", "id" => "re_2", "amount" => 300}
          ],
          "has_more" => false,
          "url" => "/v1/charges/ch_123/refunds"
        }
      }

      result = Deserializer.cast(data)
      assert %Stripe.Resources.Charge{} = result
      assert %{has_more: false, url: "/v1/charges/ch_123/refunds"} = result.refunds
      assert result.refunds.has_more == false
      assert result.refunds.url == "/v1/charges/ch_123/refunds"
      # The embedded list's data items should be recursively cast
      assert [_, _] = result.refunds.data
      assert %Stripe.Resources.Refund{id: "re_1"} = hd(result.refunds.data)
    end
  end

  describe "cast/2 deeply nested shapes" do
    test "casts InvoiceLineItem.Parent.SubscriptionItemDetails to atom-key maps" do
      data = %{
        "object" => "line_item",
        "id" => "il_123",
        "amount" => 1000,
        "currency" => "usd",
        "parent" => %{
          "type" => "subscription_item_details",
          "subscription_item_details" => %{
            "invoice_item" => "ii_123",
            "proration" => true,
            "proration_details" => %{
              "credited_items" => %{
                "invoice" => "in_456",
                "invoice_line_items" => ["il_789"]
              }
            },
            "subscription" => "sub_123",
            "subscription_item" => "si_123"
          },
          "invoice_item_details" => nil
        }
      }

      result = Deserializer.cast(data)
      assert %Stripe.Resources.InvoiceLineItem{} = result
      assert %{type: "subscription_item_details"} = result.parent

      # Nested response shapes are atom-key maps, not compiled child structs.
      sub_details = result.parent.subscription_item_details
      assert sub_details.proration == true
      assert sub_details.subscription == "sub_123"
      assert sub_details.subscription_item == "si_123"

      # 3 levels deep
      assert %{credited_items: %{invoice: "in_456"}} = sub_details.proration_details
      assert sub_details.proration_details.credited_items.invoice == "in_456"
    end
  end

  describe "cast/2 expandable fields" do
    test "expandable field as string ID passes through" do
      data = %{
        "object" => "charge",
        "id" => "ch_123",
        "customer" => "cus_456"
      }

      result = Deserializer.cast(data)
      assert result.customer == "cus_456"
    end

    test "expandable field as expanded object is recursively cast" do
      data = %{
        "object" => "charge",
        "id" => "ch_123",
        "customer" => %{
          "object" => "customer",
          "id" => "cus_456",
          "email" => "test@example.com"
        }
      }

      result = Deserializer.cast(data)
      assert %Stripe.Resources.Customer{} = result.customer
      assert result.customer.id == "cus_456"
      assert result.customer.email == "test@example.com"
    end
  end

  describe "cast/2 expandable field edge cases" do
    test "array of expandable objects with mixed string IDs and expanded objects" do
      data = %{
        "object" => "list",
        "data" => [
          %{
            "object" => "charge",
            "id" => "ch_1",
            "customer" => "cus_unexpanded"
          },
          %{
            "object" => "charge",
            "id" => "ch_2",
            "customer" => %{
              "object" => "customer",
              "id" => "cus_expanded",
              "email" => "expanded@test.com"
            }
          }
        ],
        "has_more" => false,
        "url" => "/v1/charges"
      }

      result = Deserializer.cast(data)
      assert %Stripe.ListObject{} = result
      [charge1, charge2] = result.data

      # First charge: customer is unexpanded string ID
      assert charge1.customer == "cus_unexpanded"

      # Second charge: customer is expanded to a Customer struct
      assert %Stripe.Resources.Customer{id: "cus_expanded"} = charge2.customer
      assert charge2.customer.email == "expanded@test.com"
    end

    test "nested expanded objects inside paginated response" do
      data = %{
        "object" => "list",
        "data" => [
          %{
            "object" => "charge",
            "id" => "ch_1",
            "balance_transaction" => %{
              "object" => "balance_transaction",
              "id" => "txn_1",
              "amount" => 2000
            }
          }
        ],
        "has_more" => false,
        "url" => "/v1/charges"
      }

      result = Deserializer.cast(data)
      charge = hd(result.data)
      assert %Stripe.Resources.Charge{} = charge
      assert %Stripe.Resources.BalanceTransaction{id: "txn_1"} = charge.balance_transaction
      assert charge.balance_transaction.amount == 2000
    end

    test "deeply nested expanded objects (charge -> payment_intent -> customer)" do
      data = %{
        "object" => "charge",
        "id" => "ch_1",
        "payment_intent" => %{
          "object" => "payment_intent",
          "id" => "pi_1",
          "customer" => %{
            "object" => "customer",
            "id" => "cus_1",
            "email" => "deep@test.com"
          }
        }
      }

      result = Deserializer.cast(data)
      assert %Stripe.Resources.Charge{} = result
      assert %Stripe.Resources.PaymentIntent{} = result.payment_intent
      assert %Stripe.Resources.Customer{} = result.payment_intent.customer
      assert result.payment_intent.customer.email == "deep@test.com"
    end

    test "list field with no nested metadata but objects inside" do
      # A field that is a list of scalar values should pass through unchanged.
      data = %{
        "object" => "customer",
        "id" => "cus_1",
        "preferred_locales" => ["en", "fr"]
      }

      result = Deserializer.cast(data)
      assert result.preferred_locales == ["en", "fr"]
    end
  end

  describe "cast/2 event data deserialization" do
    test "event.data is an EventData struct" do
      data = %{
        "object" => "event",
        "id" => "evt_123",
        "type" => "invoice.created",
        "data" => %{
          "object" => %{
            "id" => "inv_123",
            "object" => "invoice",
            "amount_due" => 5000
          },
          "previous_attributes" => nil
        }
      }

      result = Deserializer.cast(data)
      assert %Stripe.Resources.Event{} = result
      assert %Stripe.Resources.EventData{} = result.data
    end

    test "event.data.object is cast to typed resource struct" do
      data = %{
        "object" => "event",
        "id" => "evt_123",
        "type" => "invoice.created",
        "data" => %{
          "object" => %{
            "id" => "inv_123",
            "object" => "invoice",
            "amount_due" => 5000
          },
          "previous_attributes" => nil
        }
      }

      result = Deserializer.cast(data)
      assert %Stripe.Resources.Invoice{} = result.data.object
      assert result.data.object.id == "inv_123"
      assert result.data.object.amount_due == 5000
    end

    test "event.data.object works with charge type" do
      data = %{
        "object" => "event",
        "id" => "evt_456",
        "type" => "charge.succeeded",
        "data" => %{
          "object" => %{
            "id" => "ch_789",
            "object" => "charge",
            "amount" => 2000,
            "currency" => "usd"
          },
          "previous_attributes" => nil
        }
      }

      result = Deserializer.cast(data)
      assert %Stripe.Resources.Charge{} = result.data.object
      assert result.data.object.id == "ch_789"
      assert result.data.object.amount == 2000
    end

    test "event.data.previous_attributes is nil when absent" do
      data = %{
        "object" => "event",
        "id" => "evt_123",
        "type" => "invoice.created",
        "data" => %{
          "object" => %{"id" => "inv_123", "object" => "invoice"},
          "previous_attributes" => nil
        }
      }

      result = Deserializer.cast(data)
      assert result.data.previous_attributes == nil
    end

    test "event.data.previous_attributes is a raw map when present" do
      data = %{
        "object" => "event",
        "id" => "evt_123",
        "type" => "invoice.updated",
        "data" => %{
          "object" => %{"id" => "inv_123", "object" => "invoice"},
          "previous_attributes" => %{"amount_due" => 3000}
        }
      }

      result = Deserializer.cast(data)
      assert %Stripe.Resources.EventData{} = result.data
      assert result.data.previous_attributes == %{"amount_due" => 3000}
    end
  end

  describe "cast/2 V2 objects" do
    test "casts V2 object to struct" do
      data = %{
        "object" => "v2.billing.meter_event",
        "event_name" => "api_calls",
        "identifier" => "id_123",
        "livemode" => false,
        "created" => "2024-01-01T00:00:00Z",
        "timestamp" => "2024-01-01T00:00:00Z",
        "payload" => %{"value" => "10"}
      }

      result = Deserializer.cast(data, api_mode: :v2)
      assert %Stripe.Resources.V2.Billing.MeterEvent{} = result
      assert result.event_name == "api_calls"
      assert result.identifier == "id_123"
      assert result.livemode == false
    end

    test "V2 mode can resolve V1 objects embedded in V2 responses" do
      data = %{
        "object" => "charge",
        "id" => "ch_123"
      }

      result = Deserializer.cast(data, api_mode: :v2)
      assert %Stripe.Resources.Charge{id: "ch_123"} = result
    end
  end

  describe "cast/2 passthrough" do
    test "nil passes through" do
      assert Deserializer.cast(nil) == nil
    end

    test "string passes through" do
      assert Deserializer.cast("hello") == "hello"
    end

    test "integer passes through" do
      assert Deserializer.cast(42) == 42
    end

    test "top-level list casts each element individually" do
      data = [
        %{"object" => "charge", "id" => "ch_1"},
        %{"object" => "charge", "id" => "ch_2"},
        %{"id" => "raw_map"}
      ]

      result = Deserializer.cast(data)
      assert [_, _, _] = result
      assert %Stripe.Resources.Charge{id: "ch_1"} = Enum.at(result, 0)
      assert %Stripe.Resources.Charge{id: "ch_2"} = Enum.at(result, 1)
      assert %{"id" => "raw_map"} = Enum.at(result, 2)
    end
  end
end
