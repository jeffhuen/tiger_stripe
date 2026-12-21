# File generated from our OpenAPI spec
defmodule Stripe.Services.V2.Signals.AccountActivityService do
  @moduledoc """
  Account Activity

  Account Activity resource for the Signals API. Account activities are available through the API for 180 days after creation.
  """
  alias Stripe.Client

  @doc """
  Create an Account Activity

  Creates a new account activity to report account registration, login, or evaluation follow-up activity.
  """
  @spec create(Client.t(), map(), keyword()) ::
          {:ok, Stripe.Resources.V2.Signals.AccountActivity.t()} | {:error, Stripe.Error.t()}
  def create(client, params \\ %{}, opts \\ []) do
    Client.request(
      client,
      :post,
      "/v2/signals/account_activities",
      Keyword.merge(opts, params: params, api_mode: :v2)
    )
  end

  @doc """
  Delete an Account Activity

  Deletes an AccountActivity by its ID.
  """
  @spec delete(Client.t(), String.t(), map(), keyword()) ::
          {:ok, term()} | {:error, Stripe.Error.t()}
  def delete(client, id, params \\ %{}, opts \\ []) do
    Client.request(
      client,
      :delete,
      "/v2/signals/account_activities/#{id}",
      Keyword.merge(opts, params: params, api_mode: :v2)
    )
  end

  @doc """
  Retrieve an Account Activity

  Retrieves an AccountActivity by its ID.
  """
  @spec retrieve(Client.t(), String.t(), map(), keyword()) ::
          {:ok, Stripe.Resources.V2.Signals.AccountActivity.t()} | {:error, Stripe.Error.t()}
  def retrieve(client, id, params \\ %{}, opts \\ []) do
    Client.request(
      client,
      :get,
      "/v2/signals/account_activities/#{id}",
      Keyword.merge(opts, params: params, api_mode: :v2)
    )
  end
end
