# File generated from our OpenAPI spec
defmodule Stripe.Services.V2.Signals.AccountSignalService do
  @moduledoc """
  Account Signal

  An automatically evaluated signal on an account. Each Account Signal object corresponds to
  exactly one signal type, indicated by type. Only the type-specific field is populated; other
  type-specific payload fields are null. If an account has multiple signals, Stripe creates
  separate account signal objects. Account signals are available through the API for 180 days after creation.
  """
  alias Stripe.Client

  @doc """
  List Account Signals

  Lists AccountSignals for a given account or customer, newest first. Signals more than 180 days old are omitted.
  By default, returns only the latest matching AccountSignal for each requested signal type.
  Set latest_per_type to false to include matching historical signals. Filtering and latest-per-type selection occur before pagination.
  """
  @spec list(Client.t(), map(), keyword()) ::
          {:ok, Stripe.V2.ListObject.t()} | {:error, Stripe.Error.t()}
  def list(client, params \\ %{}, opts \\ []) do
    Client.request(
      client,
      :get,
      "/v2/signals/account_signals",
      Keyword.merge(opts, params: params, api_mode: :v2)
    )
  end

  @doc """
  Retrieve an Account Signal

  Retrieves an AccountSignal by its ID for up to 180 days after creation. Signals more than 180 days old are inaccessible.
  """
  @spec retrieve(Client.t(), String.t(), map(), keyword()) ::
          {:ok, Stripe.Resources.V2.Signals.AccountSignal.t()} | {:error, Stripe.Error.t()}
  def retrieve(client, id, params \\ %{}, opts \\ []) do
    Client.request(
      client,
      :get,
      "/v2/signals/account_signals/#{id}",
      Keyword.merge(opts, params: params, api_mode: :v2)
    )
  end
end
