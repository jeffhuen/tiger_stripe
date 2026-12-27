defmodule Stripe.Deserializer do
  @moduledoc """
  Deserializes JSON strings and raw maps into typed Stripe structs.

  Used internally by the client to cast API responses. Also provides
  `from_json/1` for manual deserialization of JSON payloads.
  """

  alias Stripe.{EventTypes, ObjectTypes}
  alias Stripe.Resources.V2.Core.Event

  @doc """
  Decode a JSON string and cast into typed structs.
  """
  @spec from_json(String.t()) :: {:ok, term()} | {:error, term()}
  def from_json(json_string) when is_binary(json_string) do
    case JSON.decode(json_string) do
      {:ok, data} -> {:ok, cast(data)}
      {:error, _} = error -> error
    end
  end

  @spec cast(map() | list() | term()) :: struct() | map() | list() | term()

  # V1 list
  def cast(%{"object" => "list"} = data) do
    %Stripe.ListObject{
      object: data["object"],
      data: data["data"] |> List.wrap() |> cast(),
      has_more: data["has_more"],
      url: data["url"],
      next_page_token: data["next_page_token"]
    }
  end

  # V1 search result
  def cast(%{"object" => "search_result"} = data) do
    %Stripe.SearchResult{
      object: data["object"],
      data: data["data"] |> List.wrap() |> cast(),
      has_more: data["has_more"],
      url: data["url"],
      next_page: data["next_page"],
      total_count: data["total_count"]
    }
  end

  # V2 list (detected by next_page_url key + data being a list)
  def cast(%{"next_page_url" => _, "data" => items} = data) when is_list(items) do
    %Stripe.V2.ListObject{
      object: data["object"],
      data: cast(items),
      next_page_url: data["next_page_url"],
      previous_page_url: data["previous_page_url"]
    }
  end

  # V2 event, from the API or a webhook. The event type decides what `data` holds.
  def cast(%{"object" => "v2.core.event"} = data) do
    EventTypes.event_type_to_module()
    |> Map.get(data["type"], Event)
    |> populate_struct(data)
  end

  # The response of a V2 delete call, for example read back from storage. No live V2 object
  # has a `deleted` field.
  def cast(%{"id" => id, "object" => "v2." <> _ = object_name, "deleted" => true}) do
    %Stripe.V2.DeletedObject{id: id, object: object_name}
  end

  # Stripe can leave the name out of a V2 receipt, but not out of a deleted V1 object.
  def cast(%{"id" => id, "object" => nil, "deleted" => true}) do
    %Stripe.V2.DeletedObject{id: id}
  end

  # Object with known type
  def cast(%{"object" => object_name} = data) do
    case ObjectTypes.object_name_to_module() do
      %{^object_name => module} -> populate_struct(module, data)
      _ -> data
    end
  end

  # Map without "object" key — return raw
  def cast(%{} = data), do: data

  # Top-level list — cast each element
  def cast(data) when is_list(data), do: Enum.map(data, &cast/1)

  # Scalars (string, integer, nil, etc.) — passthrough
  def cast(data), do: data

  # -- Private ----------------------------------------------------------------

  defp populate_struct(module, data) do
    Code.ensure_loaded!(module)

    nested_fields =
      if function_exported?(module, :__nested_fields__, 0),
        do: module.__nested_fields__(),
        else: %{}

    fields =
      for {key, _default} <- Map.from_struct(module.__struct__()) do
        name = Atom.to_string(key)
        {key, cast_with_metadata(Map.get(nested_fields, name, :scalar), data[name])}
      end

    struct(module, fields)
  end

  # Stripe.Generator.NestedFields describes the metadata.
  #
  # Free-form data, such as `metadata`. Its keys are not field names, and an "object" key
  # in it does not name a Stripe type.
  defp cast_with_metadata(:raw, raw), do: raw

  defp cast_with_metadata({:list, metadata}, raw) when is_list(raw) do
    Enum.map(raw, &cast_with_metadata(metadata, &1))
  end

  defp cast_with_metadata({:map, metadata}, raw) when is_map(raw) do
    Map.new(raw, fn {key, value} -> {key, cast_with_metadata(metadata, value)} end)
  end

  defp cast_with_metadata({:resource, module}, %{} = raw), do: populate_struct(module, raw)

  defp cast_with_metadata(%{fields: fields}, %{} = raw) do
    known =
      fields
      |> Enum.map(fn {string_key, metadata} ->
        atom_key = String.to_atom(string_key)
        raw_value = Map.get(raw, string_key)
        {atom_key, cast_with_metadata(metadata, raw_value)}
      end)
      |> Map.new()

    unknown =
      raw
      |> Enum.reject(fn {key, _value} -> Map.has_key?(fields, key) end)
      |> Map.new()

    Map.merge(unknown, known)
  end

  # A scalar, the id of an object that is not expanded, or an object with an object name.
  defp cast_with_metadata(_metadata, raw), do: cast(raw)
end
