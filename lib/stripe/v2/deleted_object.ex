defmodule Stripe.V2.DeletedObject do
  @moduledoc """
  What a V2 delete call returns: the `id` of the deleted object and the name of its type,
  such as `"v2.core.event_destination"`.

  `deleted` is `true`, as on the struct that most V1 delete calls return.
  """

  @type t :: %__MODULE__{id: String.t(), object: String.t() | nil, deleted: true}

  defstruct [:id, :object, deleted: true]
end
