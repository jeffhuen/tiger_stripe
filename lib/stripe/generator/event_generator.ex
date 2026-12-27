defmodule Stripe.Generator.EventGenerator do
  @moduledoc false

  alias Stripe.Generator.DocFormatter
  alias Stripe.Generator.Naming
  alias Stripe.Generator.NestedFields

  @file_header "# File generated from our OpenAPI spec"

  @doc """
  Generate event-related modules from parsed spec.

  Produces:
    - `events.ex` — flat list of all known event type strings
    - Per-event typed modules for thin events

  Returns `[{file_path, content}]`.
  """
  def generate(spec) do
    ref_to_module = NestedFields.ref_to_module(spec.resources)

    per_event =
      spec.event_types
      |> Enum.filter(fn {_type, event} -> event.kind == "thin" end)
      |> Enum.sort_by(fn {type, _} -> type end)
      |> Enum.map(&generate_event_module(&1, ref_to_module))

    [generate_event_constants(spec.event_types) | per_event]
  end

  # -- Event Constants (events.ex) --------------------------------------------

  defp generate_event_constants(event_types) do
    entries =
      event_types
      |> Enum.sort_by(fn {type, _} -> type end)
      |> Enum.map_join(",\n", fn {type, _} -> ~s(    "#{type}") end)

    content = """
    #{@file_header}
    defmodule Stripe.Events do
      @moduledoc "Known Stripe event types, and the object that a V2 event is about."

      @event_types [
    #{entries}
      ]

      @doc "List of all known Stripe event types."
      def event_types, do: @event_types

      @doc "Check if a string is a known event type."
      def valid_event_type?(type), do: type in @event_types

      @doc \"\"\"
      Fetches the object that a V2 event is about, in its current state.

      The event decides in which account the object is, so the request uses
      `event.context` and leaves out the account and context of the client.

      Raises `FunctionClauseError` if `event.related_object` is `nil`.
      \"\"\"
      @spec fetch_related_object(struct(), Stripe.Client.t()) ::
              {:ok, struct() | map()} | {:error, Stripe.Error.t()}
      def fetch_related_object(%{related_object: %{url: "/" <> _ = url}} = event, client) do
        Stripe.Client.request(client, :get, url,
          stripe_account: nil,
          stripe_context: event.context
        )
      end
    end
    """

    {"lib/stripe/events.ex", content}
  end

  # -- Per-Event Typed Modules ------------------------------------------------

  defp generate_event_module({event_type, event}, ref_to_module) do
    module = Naming.event_module(event_type)
    file_path = Naming.module_to_path(module)
    module_name = inspect(module)

    # Not every event is about an object, but a handler for all events can ask each one.
    fields =
      ["related_object" | Enum.map(event.properties, & &1.name)]
      |> Enum.uniq()
      |> Enum.sort()
      |> Enum.map_join(", ", &":#{&1}")

    data_shape = event.inner_types["data"]
    data_type_code = if data_shape, do: render_data_types(data_shape, ["data"]), else: ""

    moduledoc =
      case event.description do
        nil ->
          "Event notification for `#{event_type}`."

        "" ->
          "Event notification for `#{event_type}`."

        desc ->
          case DocFormatter.html_to_markdown(desc) do
            nil -> "Event notification for `#{event_type}`."
            md -> DocFormatter.escape_for_heredoc(md)
          end
      end

    content = """
    #{@file_header}
    defmodule #{module_name} do
      @moduledoc \"\"\"
      #{moduledoc}
      \"\"\"

    #{data_type_code}

      defstruct [#{fields}]

      def lookup_type, do: "#{event_type}"

      #{NestedFields.render(event, ref_to_module)}
    end
    """

    {file_path, content}
  end

  # -- Types of the `data` field ----------------------------------------------

  defp render_data_types(shape, path) do
    child_types =
      shape.inner_types
      |> Enum.sort_by(fn {field, _inner} -> field end)
      |> Enum.map_join(fn {field, inner} -> render_data_types(inner, path ++ [field]) end)

    fields =
      Enum.map_join(shape.properties, "", fn p ->
        "optional(#{atom_literal(p.name)}) => #{data_type(p, shape, path)} | nil,\n"
      end)

    """
    #{child_types}
      @typedoc \"\"\"
    #{DocFormatter.build_typedoc_table(shape.properties)}
      \"\"\"
      @type #{local_type_name(path)} :: %{
        #{fields}optional(String.t()) => term()
      }
    """
  end

  defp data_type(property, shape, path) do
    type = "#{local_type_name(path ++ [property.name])}()"

    cond do
      not is_map_key(shape.inner_types, property.name) -> "term()"
      match?({:list, _}, property.type) -> "[#{type}]"
      true -> type
    end
  end

  defp atom_literal(name), do: name |> String.to_atom() |> inspect()

  defp local_type_name(path) do
    path
    |> Enum.map(&safe_type_part/1)
    |> Enum.join("_")
  end

  defp safe_type_part(part) do
    part =
      part
      |> Macro.underscore()
      |> String.replace(~r/[^a-zA-Z0-9_]/, "_")

    if String.match?(part, ~r/^\d/), do: "field_#{part}", else: part
  end
end
