# File generated from our OpenAPI spec
defmodule Stripe.Services.Terminal.DeviceDeployGroupService do
  @moduledoc """
  DeviceDeployGroup

  A device deploy group represents the deployable device assets for a set of readers with the same device type at a particular location.
  """
  alias Stripe.Client

  @doc """
  Create a DeviceDeployGroup

  Creates a new `DeviceDeployGroup` object.
  """
  @spec create(Client.t(), map(), keyword()) ::
          {:ok, Stripe.Resources.Terminal.DeviceDeployGroup.t()} | {:error, Stripe.Error.t()}
  def create(client, params \\ %{}, opts \\ []) do
    Client.request(
      client,
      :post,
      "/v1/terminal/device_deploy_groups",
      Keyword.merge(opts, params: params)
    )
  end

  @doc """
  Delete a DeviceDeployGroup

  Deletes a `DeviceDeployGroup` object. Remove all location assignments from the deploy group before deleting it.
  """
  @spec delete(Client.t(), String.t(), map(), keyword()) ::
          {:ok, Stripe.Resources.Terminal.DeviceDeployGroup.t()} | {:error, Stripe.Error.t()}
  def delete(client, device_deploy_group, params \\ %{}, opts \\ []) do
    Client.request(
      client,
      :delete,
      "/v1/terminal/device_deploy_groups/#{device_deploy_group}",
      Keyword.merge(opts, params: params)
    )
  end

  @doc """
  List all DeviceDeployGroups

  Returns a list of `DeviceDeployGroup` objects.
  """
  @spec list(Client.t(), map(), keyword()) ::
          {:ok, Stripe.ListObject.t()} | {:error, Stripe.Error.t()}
  def list(client, params \\ %{}, opts \\ []) do
    Client.request(
      client,
      :get,
      "/v1/terminal/device_deploy_groups",
      Keyword.merge(opts, params: params)
    )
  end

  @doc """
  Retrieve a DeviceDeployGroup

  Retrieves a `DeviceDeployGroup` object.
  """
  @spec retrieve(Client.t(), String.t(), map(), keyword()) ::
          {:ok, Stripe.Resources.Terminal.DeviceDeployGroup.t()} | {:error, Stripe.Error.t()}
  def retrieve(client, device_deploy_group, params \\ %{}, opts \\ []) do
    Client.request(
      client,
      :get,
      "/v1/terminal/device_deploy_groups/#{device_deploy_group}",
      Keyword.merge(opts, params: params)
    )
  end

  @doc """
  Update a DeviceDeployGroup

  Updates a new `DeviceDeployGroup` object.
  """
  @spec update(Client.t(), String.t(), map(), keyword()) ::
          {:ok, Stripe.Resources.Terminal.DeviceDeployGroup.t()} | {:error, Stripe.Error.t()}
  def update(client, device_deploy_group, params \\ %{}, opts \\ []) do
    Client.request(
      client,
      :post,
      "/v1/terminal/device_deploy_groups/#{device_deploy_group}",
      Keyword.merge(opts, params: params)
    )
  end
end
