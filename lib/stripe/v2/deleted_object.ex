defmodule Stripe.V2.DeletedObject do
  @moduledoc """
  What a V2 delete call returns: the `id` of the deleted object and the name of its type,
  such as `"v2.core.event_destination"`.

  Most V1 delete calls return the struct of the object, with `deleted: true`.
  """

  @type t :: %__MODULE__{id: String.t(), object: String.t() | nil}

  defstruct [:id, :object]
end
