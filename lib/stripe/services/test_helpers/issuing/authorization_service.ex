# File generated from our OpenAPI spec
defmodule Stripe.Services.TestHelpers.Issuing.AuthorizationService do
  @moduledoc """
  Authorization API operations.
  """
  alias Stripe.Client

  @doc """
  Capture an Authorization in a sandbox

  Capture an Authorization in a sandbox.
  """
  @spec capture(Client.t(), String.t(), map(), keyword()) ::
          {:ok, Stripe.Resources.Issuing.Authorization.t()} | {:error, Stripe.Error.t()}
  def capture(client, authorization, params \\ %{}, opts \\ []) do
    Client.request(
      client,
      :post,
      "/v1/test_helpers/issuing/authorizations/#{authorization}/capture",
      Keyword.merge(opts, params: params)
    )
  end

  @doc """
  Create an Authorization in a sandbox

  Create an Authorization in a sandbox.
  """
  @spec create(Client.t(), map(), keyword()) ::
          {:ok, Stripe.Resources.Issuing.Authorization.t()} | {:error, Stripe.Error.t()}
  def create(client, params \\ %{}, opts \\ []) do
    Client.request(
      client,
      :post,
      "/v1/test_helpers/issuing/authorizations",
      Keyword.merge(opts, params: params)
    )
  end

  @doc """
  Expire an Authorization in a sandbox

  Expire an Authorization in a sandbox.
  """
  @spec expire(Client.t(), String.t(), map(), keyword()) ::
          {:ok, Stripe.Resources.Issuing.Authorization.t()} | {:error, Stripe.Error.t()}
  def expire(client, authorization, params \\ %{}, opts \\ []) do
    Client.request(
      client,
      :post,
      "/v1/test_helpers/issuing/authorizations/#{authorization}/expire",
      Keyword.merge(opts, params: params)
    )
  end

  @doc """
  Finalize an Authorization's amount in a sandbox

  Finalize the amount on an Authorization prior to capture, when the initial authorization was for an estimated amount.
  """
  @spec finalize_amount(Client.t(), String.t(), map(), keyword()) ::
          {:ok, Stripe.Resources.Issuing.Authorization.t()} | {:error, Stripe.Error.t()}
  def finalize_amount(client, authorization, params \\ %{}, opts \\ []) do
    Client.request(
      client,
      :post,
      "/v1/test_helpers/issuing/authorizations/#{authorization}/finalize_amount",
      Keyword.merge(opts, params: params)
    )
  end

  @doc """
  Increment an Authorization in a sandbox

  Increment an Authorization in a sandbox.
  """
  @spec increment(Client.t(), String.t(), map(), keyword()) ::
          {:ok, Stripe.Resources.Issuing.Authorization.t()} | {:error, Stripe.Error.t()}
  def increment(client, authorization, params \\ %{}, opts \\ []) do
    Client.request(
      client,
      :post,
      "/v1/test_helpers/issuing/authorizations/#{authorization}/increment",
      Keyword.merge(opts, params: params)
    )
  end

  @doc """
  Respond to fraud challenge

  Respond to a fraud challenge on an Issuing Authorization in a sandbox, simulating either a confirmation of fraud or a correction of legitimacy.
  """
  @spec respond(Client.t(), String.t(), map(), keyword()) ::
          {:ok, Stripe.Resources.Issuing.Authorization.t()} | {:error, Stripe.Error.t()}
  def respond(client, authorization, params \\ %{}, opts \\ []) do
    Client.request(
      client,
      :post,
      "/v1/test_helpers/issuing/authorizations/#{authorization}/fraud_challenges/respond",
      Keyword.merge(opts, params: params)
    )
  end

  @doc """
  Reverse an Authorization in a sandbox

  Reverse an Authorization in a sandbox.
  """
  @spec reverse(Client.t(), String.t(), map(), keyword()) ::
          {:ok, Stripe.Resources.Issuing.Authorization.t()} | {:error, Stripe.Error.t()}
  def reverse(client, authorization, params \\ %{}, opts \\ []) do
    Client.request(
      client,
      :post,
      "/v1/test_helpers/issuing/authorizations/#{authorization}/reverse",
      Keyword.merge(opts, params: params)
    )
  end
end
