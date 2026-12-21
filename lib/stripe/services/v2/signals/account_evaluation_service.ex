# File generated from our OpenAPI spec
defmodule Stripe.Services.V2.Signals.AccountEvaluationService do
  @moduledoc """
  Account Evaluation

  Account Evaluation resource for the Signals API. Account evaluations are available through the API for 180 days after creation.
  """
  alias Stripe.Client

  @doc """
  Create an Account Evaluation

  Creates a new account evaluation to request signal evaluations on an account, customer, or inline account data.
  """
  @spec create(Client.t(), map(), keyword()) ::
          {:ok, Stripe.Resources.V2.Signals.AccountEvaluation.t()} | {:error, Stripe.Error.t()}
  def create(client, params \\ %{}, opts \\ []) do
    Client.request(
      client,
      :post,
      "/v2/signals/account_evaluations",
      Keyword.merge(opts, params: params, api_mode: :v2)
    )
  end

  @doc """
  Retrieve an Account Evaluation

  Retrieves an AccountEvaluation by its ID for up to 180 days after creation. Evaluations more than 180 days old are inaccessible.
  """
  @spec retrieve(Client.t(), String.t(), map(), keyword()) ::
          {:ok, Stripe.Resources.V2.Signals.AccountEvaluation.t()} | {:error, Stripe.Error.t()}
  def retrieve(client, id, params \\ %{}, opts \\ []) do
    Client.request(
      client,
      :get,
      "/v2/signals/account_evaluations/#{id}",
      Keyword.merge(opts, params: params, api_mode: :v2)
    )
  end
end
