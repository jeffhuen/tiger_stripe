# File generated from our OpenAPI spec
defmodule Stripe.Services.Terminal.DeviceAssetVersionService do
  @moduledoc """
  DeviceAssetVersion

  A DeviceAssetVersion defines a unique version of a DeviceAsset.
  """
  alias Stripe.Client

  @doc """
  Archive a DeviceAssetVersion

  Archives a `DeviceAssetVersion` object.
  """
  @spec archive(Client.t(), String.t(), map(), keyword()) ::
          {:ok, Stripe.Resources.Terminal.DeviceAssetVersion.t()} | {:error, Stripe.Error.t()}
  def archive(client, device_asset_version, params \\ %{}, opts \\ []) do
    Client.request(
      client,
      :post,
      "/v1/terminal/device_asset_versions/#{device_asset_version}/archive",
      Keyword.merge(opts, params: params)
    )
  end

  @doc """
  Create a DeviceAssetVersion

  Creates a new `DeviceAssetVersion` object.
  """
  @spec create(Client.t(), map(), keyword()) ::
          {:ok, Stripe.Resources.Terminal.DeviceAssetVersion.t()} | {:error, Stripe.Error.t()}
  def create(client, params \\ %{}, opts \\ []) do
    Client.request(
      client,
      :post,
      "/v1/terminal/device_asset_versions",
      Keyword.merge(opts, params: params)
    )
  end

  @doc """
  List all DeviceAssetVersions

  Returns a list of `DeviceAssetVersion` objects.
  """
  @spec list(Client.t(), map(), keyword()) ::
          {:ok, Stripe.ListObject.t()} | {:error, Stripe.Error.t()}
  def list(client, params \\ %{}, opts \\ []) do
    Client.request(
      client,
      :get,
      "/v1/terminal/device_asset_versions",
      Keyword.merge(opts, params: params)
    )
  end

  @doc """
  Retrieve a DeviceAssetVersion

  Retrieve a `DeviceAssetVersion` object.
  """
  @spec retrieve(Client.t(), String.t(), map(), keyword()) ::
          {:ok, Stripe.Resources.Terminal.DeviceAssetVersion.t()} | {:error, Stripe.Error.t()}
  def retrieve(client, device_asset_version, params \\ %{}, opts \\ []) do
    Client.request(
      client,
      :get,
      "/v1/terminal/device_asset_versions/#{device_asset_version}",
      Keyword.merge(opts, params: params)
    )
  end

  @doc """
  Unarchive a DeviceAssetVersion

  Unarchives a `DeviceAssetVersion` object.
  """
  @spec unarchive(Client.t(), String.t(), map(), keyword()) ::
          {:ok, Stripe.Resources.Terminal.DeviceAssetVersion.t()} | {:error, Stripe.Error.t()}
  def unarchive(client, device_asset_version, params \\ %{}, opts \\ []) do
    Client.request(
      client,
      :post,
      "/v1/terminal/device_asset_versions/#{device_asset_version}/unarchive",
      Keyword.merge(opts, params: params)
    )
  end

  @doc """
  Update a DeviceAssetVersion

  Update a `DeviceAssetVersion` object.
  """
  @spec update(Client.t(), String.t(), map(), keyword()) ::
          {:ok, Stripe.Resources.Terminal.DeviceAssetVersion.t()} | {:error, Stripe.Error.t()}
  def update(client, device_asset_version, params \\ %{}, opts \\ []) do
    Client.request(
      client,
      :post,
      "/v1/terminal/device_asset_versions/#{device_asset_version}",
      Keyword.merge(opts, params: params)
    )
  end
end
