defmodule StripeTest do
  use ExUnit.Case

  test "client/1 creates a client with defaults" do
    client = Stripe.client("sk_test_123")
    assert client.api_key == "sk_test_123"
    assert client.api_base == "https://api.stripe.com"
    assert client.max_retries == 2
    assert client.finch == Stripe.Finch
  end

  test "client/2 accepts options" do
    client =
      Stripe.client("sk_test_123",
        api_version: "2026-08-26.dahlia",
        stripe_account: "acct_abc",
        max_retries: 5
      )

    assert client.api_version == "2026-08-26.dahlia"
    assert client.stripe_account == "acct_abc"
    assert client.max_retries == 5
  end

  test "version/0 returns a version string" do
    assert is_binary(Stripe.version())
    assert Stripe.version() =~ ~r/^\d+\.\d+\.\d+/
  end

  test "package description fits Hex metadata limit" do
    description = Mix.Project.config()[:package][:description]

    assert String.length(description) <= 300
  end

  test "application does not auto-start a supervisor" do
    assert Application.spec(:tiger_stripe, :mod) == []
  end

  test "child_spec/1 returns the Finch child spec for the default pool" do
    assert %{
             id: Stripe.Finch,
             start: {Finch, :start_link, [[name: Stripe.Finch]]}
           } = Stripe.child_spec([])
  end

  test "child_spec/1 sets :open_timeout on the default pool" do
    assert %{start: {Finch, :start_link, [finch_opts]}} = Stripe.child_spec(open_timeout: 30_000)

    assert finch_opts[:name] == Stripe.Finch
    assert finch_opts[:pools].default[:conn_opts][:transport_opts][:timeout] == 30_000
    refute Keyword.has_key?(finch_opts, :open_timeout)
  end

  test "child_spec/1 keeps the caller's pools and rejects a timeout it would ignore" do
    pools = %{default: [size: 10]}

    assert %{start: {Finch, :start_link, [finch_opts]}} = Stripe.child_spec(pools: pools)
    assert finch_opts[:pools] == pools

    assert_raise ArgumentError, ~r/:open_timeout or :pools/, fn ->
      Stripe.child_spec(pools: pools, open_timeout: 5_000)
    end
  end
end
