# File generated from our OpenAPI spec
defmodule Stripe.Resources.SwishHandleRedirectOrDisplayQrCode do
  @moduledoc """
  PaymentIntentNextActionSwishHandleRedirectOrDisplayQrCode
  """

  @typedoc """
  * `hosted_instructions_url` - The URL to the hosted Swish instructions page, which allows customers to view the QR code. Max length: 5000.
  * `mobile_auth_url` - The url for mobile redirect based auth (for internal use only and not typically available in standard API requests). Max length: 5000.
  * `qr_code` - Expandable.
  """
  @type t :: %__MODULE__{}

  defstruct [:hosted_instructions_url, :mobile_auth_url, :qr_code]

  def expandable_fields, do: ["qr_code"]

  def __nested_fields__ do
    %{"qr_code" => {:resource, Stripe.Resources.SwishQrCode}}
  end
end
