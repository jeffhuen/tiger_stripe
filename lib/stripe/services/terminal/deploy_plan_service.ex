# File generated from our OpenAPI spec
defmodule Stripe.Services.Terminal.DeployPlanService do
  @moduledoc """
  DeployPlan

  A DeployPlan includes deployment instructions and to-be-deployed assets for a given deploy group.
  """
  alias Stripe.Client

  @doc """
  Activate progressive DeployPlan

  Moving `DeployPlan` to activated state.
  """
  @spec activate(Client.t(), String.t(), map(), keyword()) ::
          {:ok, Stripe.Resources.Terminal.DeployPlan.t()} | {:error, Stripe.Error.t()}
  def activate(client, deploy_plan, params \\ %{}, opts \\ []) do
    Client.request(
      client,
      :post,
      "/v1/terminal/deploy_plans/#{deploy_plan}/activate",
      Keyword.merge(opts, params: params)
    )
  end

  @doc """
  Advance progressive DeployPlan

  Advancing progress `DeployPlan` object to next rollout stage.
  """
  @spec advance(Client.t(), String.t(), map(), keyword()) ::
          {:ok, Stripe.Resources.Terminal.DeployPlan.t()} | {:error, Stripe.Error.t()}
  def advance(client, deploy_plan, params \\ %{}, opts \\ []) do
    Client.request(
      client,
      :post,
      "/v1/terminal/deploy_plans/#{deploy_plan}/advance",
      Keyword.merge(opts, params: params)
    )
  end

  @doc """
  Create a DeployPlan

  Creates a new `DeployPlan` object.
  """
  @spec create(Client.t(), map(), keyword()) ::
          {:ok, Stripe.Resources.Terminal.DeployPlan.t()} | {:error, Stripe.Error.t()}
  def create(client, params \\ %{}, opts \\ []) do
    Client.request(
      client,
      :post,
      "/v1/terminal/deploy_plans",
      Keyword.merge(opts, params: params)
    )
  end

  @doc """
  List all DeployPlans

  Returns a list of `DeployPlan` objects.
  """
  @spec list(Client.t(), map(), keyword()) ::
          {:ok, Stripe.ListObject.t()} | {:error, Stripe.Error.t()}
  def list(client, params \\ %{}, opts \\ []) do
    Client.request(client, :get, "/v1/terminal/deploy_plans", Keyword.merge(opts, params: params))
  end

  @doc """
  Pause progressive DeployPlan

  Moving `DeployPlan` to paused state.
  """
  @spec pause(Client.t(), String.t(), map(), keyword()) ::
          {:ok, Stripe.Resources.Terminal.DeployPlan.t()} | {:error, Stripe.Error.t()}
  def pause(client, deploy_plan, params \\ %{}, opts \\ []) do
    Client.request(
      client,
      :post,
      "/v1/terminal/deploy_plans/#{deploy_plan}/pause",
      Keyword.merge(opts, params: params)
    )
  end

  @doc """
  Retrieve a DeployPlan

  Retrieve a `DeployPlan` object.
  """
  @spec retrieve(Client.t(), String.t(), map(), keyword()) ::
          {:ok, Stripe.Resources.Terminal.DeployPlan.t()} | {:error, Stripe.Error.t()}
  def retrieve(client, deploy_plan, params \\ %{}, opts \\ []) do
    Client.request(
      client,
      :get,
      "/v1/terminal/deploy_plans/#{deploy_plan}",
      Keyword.merge(opts, params: params)
    )
  end
end
