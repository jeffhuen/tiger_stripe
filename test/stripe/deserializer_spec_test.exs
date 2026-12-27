defmodule Stripe.DeserializerSpecTest do
  @moduledoc """
  Checks the deserializer against the whole OpenAPI spec: every field that the spec
  describes must be on the deserialized result, under an atom key, and every object with a
  name must have the struct of that name.

  The test starts at the response of every operation and at every schema that names an
  object. It follows all fields, lists, dictionaries, and union variants from there. At
  every step it builds a response that holds only that part, casts it, and compares.

  Values are markers, not realistic data. A field whose keys the spec does not name, such
  as `metadata`, gets a map that looks like a Stripe object and must come back unchanged.
  DeserializerTest covers what depends on real values, such as an unknown object name.
  """
  use ExUnit.Case, async: true

  alias Stripe.{Deserializer, EventTypes, ObjectTypes}
  alias Stripe.Generator.Naming

  @spec_path "priv/openapi/spec3.sdk.json"

  @lookalike %{
    "object" => "customer",
    "user_key" => "probe",
    "nested" => %{"object" => "customer", "user_key" => "probe"}
  }

  setup_all do
    spec = @spec_path |> File.read!() |> RustyJson.decode!()
    %{schemas: spec["components"]["schemas"], paths: spec["paths"]}
  end

  test "every object name in the spec has a struct", %{schemas: schemas} do
    registered = ObjectTypes.object_name_to_module()

    unregistered =
      for {id, schema} <- schemas,
          name = object_name(schema, schemas),
          not is_map_key(registered, name),
          do: {id, name}

    assert unregistered == []
    assert for({name, module} <- registered, module.object_name() != name, do: name) == []
  end

  test "no response field is dropped", %{schemas: schemas, paths: paths} do
    {lost, _visited} =
      walk(operation_roots(paths, schemas) ++ object_roots(schemas), schemas, [], MapSet.new())

    assert lost == [], """
    #{length(lost)} fields are lost when a response is cast:

    #{lost |> Enum.reverse() |> Enum.take(40) |> Enum.join("\n")}
    """
  end

  defp operation_roots(paths, schemas) do
    for {path, methods} <- Enum.sort(paths),
        {method, %{"responses" => %{"200" => %{"content" => content}}}} <- methods,
        response = content["application/json"]["schema"],
        {schema, []} <- object_variants(response, schemas) do
      root("#{String.upcase(method)} #{path}", schema)
    end
  end

  defp object_roots(schemas) do
    for {id, schema} <- Enum.sort(schemas), object_name(schema, schemas), do: root(id, schema)
  end

  defp root(label, schema) do
    %{schema: schema, wrap: & &1, path: [], label: label, scope: []}
  end

  # Level by level, so that every combination is reached on its shortest path.
  defp walk([], _schemas, lost, visited), do: {lost, visited}

  defp walk(nodes, schemas, lost, visited) do
    {children, {lost, visited}} =
      Enum.flat_map_reduce(nodes, {lost, visited}, &visit(&1, schemas, &2))

    walk(children, schemas, lost, visited)
  end

  defp visit(node, schemas, {lost, visited}) do
    properties = properties(node.schema, schemas)
    probe = probe(node.schema, properties, schemas)
    response = Deserializer.cast(node.wrap.(probe))

    case fetch_path(response, node.path) do
      :error ->
        {[], {["#{node.label}: not readable in the result" | lost], visited}}

      {:ok, result} ->
        lost_here = wrong_struct(node, probe, result) ++ lost_fields(node, probe, result)
        scope = scope(node, result)
        key = {scope, node.schema}

        # A cycle (the same schema was cast the same way before), or already reported.
        if key in visited or lost_here != [],
          do: {[], {lost_here ++ lost, visited}},
          else: {children(node, properties, scope, schemas), {lost, MapSet.put(visited, key)}}
    end
  end

  # What decides how the fields below are cast: the struct they are in and the path since.
  defp scope(_node, %module{}), do: [module]
  defp scope(node, _result), do: node.scope

  defp wrong_struct(node, probe, result) do
    expected =
      case probe do
        %{"object" => "v2.core.event", "type" => type} ->
          Map.get(EventTypes.event_type_to_module(), type, Stripe.Resources.V2.Core.Event)

        %{"object" => name} ->
          ObjectTypes.object_name_to_module()[name]

        _ ->
          declared_struct(node.schema)
      end

    if expected in [nil, is_struct(result) && result.__struct__],
      do: [],
      else: ["#{node.label} (cast to #{type_name(result)}, not to #{inspect(expected)})"]
  end

  # Part of an object, such as `address`: it has a struct, but no object name.
  defp declared_struct(%{"x-stripeResource" => %{"class_name" => class_name} = resource}) do
    package = resource["in_package"] || ""

    Naming.resource_module(
      class_name,
      package |> String.split(".") |> Enum.map_join(".", &Macro.camelize/1)
    )
  end

  defp declared_struct(_schema), do: nil

  # A response without an object name has no struct, so it stays as Stripe sent it.
  defp lost_fields(%{path: []}, probe, probe), do: []

  defp lost_fields(node, probe, result) do
    for {name, value} <- probe,
        Map.fetch(result, String.to_atom(name)) != {:ok, value} or is_map_key(result, name),
        do: "#{node.label}.#{name} (cast to #{type_name(result)})"
  end

  defp children(node, properties, scope, schemas) do
    for {name, property} <- properties,
        {schema, steps} <- object_variants(property, schemas),
        do: child(node, name, schema, steps, scope, properties, schemas)
  end

  defp child(node, name, schema, steps, scope, properties, schemas) do
    siblings = probe(node.schema, properties, schemas)

    %{
      node
      | schema: schema,
        wrap: fn inner -> node.wrap.(Map.put(siblings, name, wrap_steps(steps, inner))) end,
        path: node.path ++ [{:key, name} | steps],
        label: "#{node.label}.#{name}",
        scope: scope ++ [name | steps]
    }
  end

  # Scalars pass through the deserializer unchanged, so a marker string can stand in for
  # a value of any type. Lists must be lists: a V2 page is recognized by its `data` list.
  defp probe(schema, properties, schemas) do
    # The one map without named keys that does hold a Stripe object: `event.data.object`.
    event_data? = schema == schemas["notification_event_data"]

    marks =
      Map.new(properties, fn {name, property} ->
        property = deref(property, schemas)

        cond do
          property["type"] == "array" -> {name, ["probe:#{name}"]}
          event_data? and name == "object" -> {name, "probe:#{name}"}
          free_form?(property, schemas) -> {name, @lookalike}
          true -> {name, "probe:#{name}"}
        end
      end)

    # What the deserializer goes by must be real: the object name and the event type.
    marks = Map.merge(marks, Map.take(schema["x-stripeEvent"] || %{}, ["type"]))
    if name = object_name(schema, schemas), do: Map.put(marks, "object", name), else: marks
  end

  defp free_form?(%{"type" => "object"} = schema, schemas) do
    (schema["properties"] || %{}) == %{} and not is_map_key(schema, "x-stripeResource") and
      object_variants(Map.delete(schema, "properties"), schemas) == []
  end

  defp free_form?(_schema, _schemas), do: false

  defp object_name(schema, schemas) do
    case properties(schema, schemas) do
      %{"object" => %{"enum" => [name]}} -> name
      _ -> nil
    end
  end

  defp properties(%{"allOf" => parts} = schema, schemas) do
    Enum.reduce(parts, schema["properties"] || %{}, fn part, acc ->
      Map.merge(acc, properties(deref(part, schemas), schemas))
    end)
  end

  defp properties(schema, _schemas), do: schema["properties"] || %{}

  # Every object schema that a value can have, with the lists and dictionaries around it.
  defp object_variants(%{"$ref" => _} = ref, schemas) do
    ref |> deref(schemas) |> object_variants(schemas)
  end

  defp object_variants(%{"anyOf" => variants}, schemas) do
    Enum.flat_map(variants, &object_variants(&1, schemas))
  end

  defp object_variants(%{"oneOf" => variants}, schemas) do
    Enum.flat_map(variants, &object_variants(&1, schemas))
  end

  defp object_variants(%{"type" => "array", "items" => items}, schemas) do
    for {schema, steps} <- object_variants(items, schemas), do: {schema, [:list | steps]}
  end

  defp object_variants(schema, schemas) do
    values = with %{} = values <- schema["additionalProperties"], do: values
    dictionary = if is_map(values), do: object_variants(values, schemas), else: []

    own =
      if is_map_key(schema, "properties") or is_map_key(schema, "allOf"),
        do: [{schema, []}],
        else: []

    own ++ for {schema, steps} <- dictionary, do: {schema, [:map | steps]}
  end

  defp deref(%{"$ref" => "#/components/schemas/" <> id}, schemas), do: Map.fetch!(schemas, id)
  defp deref(schema, _schemas), do: schema

  # The object is not alone in its list, so that a list of mixed items is covered too.
  defp wrap_steps(steps, inner) do
    List.foldr(steps, inner, fn
      :list, acc -> ["probe:first", acc]
      :map, acc -> %{"some_key" => acc}
    end)
  end

  defp fetch_path(value, []), do: {:ok, value}
  defp fetch_path(["probe:first", value], [:list | rest]), do: fetch_path(value, rest)

  # A dictionary must come back with exactly the keys that were sent.
  defp fetch_path(%{"some_key" => value} = map, [:map | rest]) when map_size(map) == 1 do
    fetch_path(value, rest)
  end

  defp fetch_path(value, [{:key, name} | rest]) do
    with {:ok, value} <- fetch_key(value, name), do: fetch_path(value, rest)
  end

  defp fetch_path(_value, _steps), do: :error

  # A field is under an atom key, or under a string key where the data was not cast.
  # Under both, a caller could read the wrong one.
  defp fetch_key(%{} = map, name) do
    case {Map.fetch(map, name), Map.fetch(map, String.to_atom(name))} do
      {found, :error} -> found
      {:error, found} -> found
      _both -> :error
    end
  end

  defp fetch_key(_value, _name), do: :error

  defp type_name(%module{}), do: inspect(module)
  defp type_name(_map), do: "a map"
end
