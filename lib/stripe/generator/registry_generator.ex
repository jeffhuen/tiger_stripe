defmodule Stripe.Generator.RegistryGenerator do
  @moduledoc false

  alias Stripe.Generator.Naming

  @file_header "# File generated from our OpenAPI spec"

  @doc """
  Generate registry modules (ObjectTypes, EventTypes) and the ApiVersion constant.
  Returns `[{file_path, content}]`.
  """
  def generate(spec) do
    [
      generate_object_types(spec.resources),
      generate_event_types(spec.event_types),
      generate_api_version(spec.api_version)
    ]
  end

  # The spec's info.version is the API version the generated resources and params
  # describe. Stripe.Client sends it by default, like stripe-ruby's
  # Stripe::ApiVersion::CURRENT.
  defp generate_api_version(version) when is_binary(version) and version != "" do
    content = ~s'''
    #{@file_header}
    defmodule Stripe.ApiVersion do
      @moduledoc """
      The Stripe API version this SDK was generated against.

      `Stripe.Client` sends it as the `Stripe-Version` header unless the client or
      request sets `:api_version`.
      """

      @current #{inspect(version)}

      @doc "Returns the API version the generated resources and params describe."
      @spec current() :: String.t()
      def current, do: @current
    end
    '''

    {"lib/stripe/api_version.ex", content}
  end

  defp generate_api_version(version) do
    raise ArgumentError, "OpenAPI spec is missing info.version (got: #{inspect(version)})"
  end

  @doc """
  Maps each object name to the module that the deserializer casts it to.
  """
  def object_modules(resources) do
    for r <- resources, r.is_primary, r.object_name, into: %{} do
      {r.object_name, Naming.resource_module(r.class_name, r.package)}
    end
  end

  defp generate_object_types(resources) do
    entries =
      resources
      |> object_modules()
      |> Enum.sort()
      |> Enum.map_join(",\n", fn {name, module} -> ~s("#{name}" => #{inspect(module)}) end)

    content = """
    #{@file_header}
    defmodule Stripe.ObjectTypes do
      @moduledoc false

      def object_name_to_module do
        %{
          #{entries}
        }
      end
    end
    """

    {"lib/stripe/object_types.ex", content}
  end

  defp generate_event_types(event_types) do
    module_entries =
      event_types
      |> Enum.filter(fn {_type, meta} -> meta.kind == "thin" end)
      |> Enum.sort_by(fn {type, _} -> type end)
      |> Enum.map_join(",\n", fn {type, _} ->
        mod = inspect(Naming.event_module(type))
        ~s(      "#{type}" => #{mod})
      end)

    content = """
    #{@file_header}
    defmodule Stripe.EventTypes do
      @moduledoc false

      @doc "Maps thin event type strings to their per-event typed module."
      def event_type_to_module do
        %{
    #{module_entries}
        }
      end
    end
    """

    {"lib/stripe/event_types.ex", content}
  end
end
