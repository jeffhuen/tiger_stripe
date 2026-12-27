# File generated from our OpenAPI spec
defmodule Stripe.Resources.StatusTransitions do
  @moduledoc """
  TreasuryInboundTransfersResourceInboundTransferResourceStatusTransitions
  """

  @typedoc """
  * `canceled_at` - Timestamp describing when an InboundTransfer changed status to `canceled`. Format: Unix timestamp. Nullable.
  * `failed_at` - Timestamp describing when an InboundTransfer changed status to `failed`. Format: Unix timestamp. Nullable.
  * `posted_at` - Timestamp describing when an OutboundPayment changed status to `posted`. Format: Unix timestamp. Nullable.
  * `returned_at` - Timestamp describing when an OutboundPayment changed status to `returned`. Format: Unix timestamp. Nullable.
  * `succeeded_at` - Timestamp describing when an InboundTransfer changed status to `succeeded`. Format: Unix timestamp. Nullable.
  """
  @type t :: %__MODULE__{}

  defstruct [:canceled_at, :failed_at, :posted_at, :returned_at, :succeeded_at]
end
