defmodule Stripe.Generator.NestedFields do
  @moduledoc false

  alias Stripe.Generator.Naming

  @doc """
  Maps the schema id of each resource to its module, for `render/2`.

  A union has no fields of its own, so nothing is cast to its module.
  """
  def ref_to_module(resources) do
    for r <- resources, not r.is_union, into: %{} do
      {r.schema_id, Naming.resource_module(r.class_name, r.package)}
    end
  end

  @doc """
  Source of the `__nested_fields__/0` function of a generated struct.

  It tells the deserializer how to cast each field:

    * `%{fields: fields}` - an object that the spec describes; its keys become atoms
    * `{:resource, module}` - an object with a struct of its own
    * `{:list, metadata}` - a list of either
    * `{:map, metadata}` - either, under keys that are data, such as a currency
    * `:raw` - an object whose keys the spec does not name, such as `metadata`
    * `:scalar` - anything else; if it is a Stripe object, its object name decides

  A field that is not in the result is a `:scalar`. Returns `""` if that goes for all.
  """
  def render(shape, ref_to_module) do
    case Enum.reject(entries(shape, ref_to_module), &match?({_name, ":scalar"}, &1)) do
      [] ->
        ""

      entries ->
        """

        def __nested_fields__ do
          %{#{join(entries)}}
        end
        """
    end
  end

  defp entries(shape, ref_to_module) do
    for p <- Enum.sort_by(shape.properties, & &1.name) do
      {p.name, metadata(p.type, shape.inner_types[p.name], ref_to_module)}
    end
  end

  defp join(entries),
    do: Enum.map_join(entries, ",\n", fn {name, meta} -> ~s("#{name}" => #{meta}) end)

  # `inner` is the shape of the object that the field holds, if the spec describes one.
  defp metadata({:inner, _name}, inner, ref_to_module),
    do: "%{fields: %{#{inner |> entries(ref_to_module) |> join()}}}"

  defp metadata({:nullable, type}, inner, ref_to_module), do: metadata(type, inner, ref_to_module)

  defp metadata({:list, type}, inner, ref_to_module) do
    case metadata(type, inner, ref_to_module) do
      ":scalar" -> ":scalar"
      items -> "{:list, #{items}}"
    end
  end

  defp metadata(:map, _inner, _ref_to_module), do: ":raw"

  defp metadata({:map, type}, inner, ref_to_module) do
    case metadata(type, inner, ref_to_module) do
      values when values in [":scalar", ":raw"] -> ":raw"
      values -> "{:map, #{values}}"
    end
  end

  defp metadata({ref, schema_id}, _inner, ref_to_module) when ref in [:ref, :expandable_ref] do
    case ref_to_module do
      %{^schema_id => module} -> "{:resource, #{inspect(module)}}"
      _ -> ":scalar"
    end
  end

  defp metadata({:union, types}, inner, ref_to_module) do
    types
    |> Enum.map(&metadata(&1, inner, ref_to_module))
    |> Enum.reject(&(&1 == ":scalar"))
    |> Enum.uniq()
    |> case do
      [metadata] -> metadata
      # None or several: the object name in the data decides.
      _ -> ":scalar"
    end
  end

  defp metadata(_type, _inner, _ref_to_module), do: ":scalar"
end
