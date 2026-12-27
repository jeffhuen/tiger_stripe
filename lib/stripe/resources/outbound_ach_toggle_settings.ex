# File generated from our OpenAPI spec
defmodule Stripe.Resources.OutboundAchToggleSettings do
  @moduledoc """
  TreasuryFinancialAccountsResourceOutboundAchToggleSettings

  Toggle settings for enabling/disabling an outbound ACH specific feature
  """

  @typedoc """
  * `requested` - Whether the FinancialAccount should have the Feature.
  * `status` - Whether the Feature is operational. Possible values: `active`, `pending`, `restricted`.
  * `status_details` - Additional details; includes at least one entry when the status is not `active`. Expandable.
  """
  @type t :: %__MODULE__{}

  defstruct [:requested, :status, :status_details]

  def expandable_fields, do: ["status_details"]

  def __nested_fields__ do
    %{"status_details" => {:list, {:resource, Stripe.Resources.StatusDetails}}}
  end
end
