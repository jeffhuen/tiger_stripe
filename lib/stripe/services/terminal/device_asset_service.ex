# File generated from our OpenAPI spec
defmodule Stripe.Services.Terminal.DeviceAssetService do
  @moduledoc """
  DeviceAsset

  A DeviceAsset includes metadata to define an asset class for a device.
  """
  alias Stripe.Client

  @doc """
  Archive a DeviceAsset

  Archives a `DeviceAsset` object.
  """
  @spec archive(Client.t(), String.t(), map(), keyword()) ::
          {:ok, Stripe.Resources.Terminal.DeviceAsset.t()} | {:error, Stripe.Error.t()}
  def archive(client, device_asset, params \\ %{}, opts \\ []) do
    Client.request(
      client,
      :post,
      "/v1/terminal/device_assets/#{device_asset}/archive",
      Keyword.merge(opts, params: params)
    )
  end

  @doc """
  Create a DeviceAsset

  Creates a new `DeviceAsset` object.
  """
  @spec create(Client.t(), map(), keyword()) ::
          {:ok, Stripe.Resources.Terminal.DeviceAsset.t()} | {:error, Stripe.Error.t()}
  def create(client, params \\ %{}, opts \\ []) do
    Client.request(
      client,
      :post,
      "/v1/terminal/device_assets",
      Keyword.merge(opts, params: params)
    )
  end

  @doc """
  List all DeviceAssets

  Returns a list of `DeviceAsset` objects.
  """
  @spec list(Client.t(), map(), keyword()) ::
          {:ok, Stripe.ListObject.t()} | {:error, Stripe.Error.t()}
  def list(client, params \\ %{}, opts \\ []) do
    Client.request(
      client,
      :get,
      "/v1/terminal/device_assets",
      Keyword.merge(opts, params: params)
    )
  end

  @doc """
  Retrieve a DeviceAsset

  Retrieve a `DeviceAsset` object.
  """
  @spec retrieve(Client.t(), String.t(), map(), keyword()) ::
          {:ok, Stripe.Resources.Terminal.DeviceAsset.t()} | {:error, Stripe.Error.t()}
  def retrieve(client, device_asset, params \\ %{}, opts \\ []) do
    Client.request(
      client,
      :get,
      "/v1/terminal/device_assets/#{device_asset}",
      Keyword.merge(opts, params: params)
    )
  end

  @doc """
  Unarchive a DeviceAsset

  Unarchives a `DeviceAsset` object.
  """
  @spec unarchive(Client.t(), String.t(), map(), keyword()) ::
          {:ok, Stripe.Resources.Terminal.DeviceAsset.t()} | {:error, Stripe.Error.t()}
  def unarchive(client, device_asset, params \\ %{}, opts \\ []) do
    Client.request(
      client,
      :post,
      "/v1/terminal/device_assets/#{device_asset}/unarchive",
      Keyword.merge(opts, params: params)
    )
  end
end
