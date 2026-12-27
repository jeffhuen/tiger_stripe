# File generated from our OpenAPI spec
defmodule Stripe.Resources.UPIHandleRedirectOrDisplayQrCode do
  @moduledoc """
  PaymentIntentNextActionUpiHandleRedirectOrDisplayQrCode
  """

  @typedoc """
  * `hosted_instructions_url` - The URL to the hosted UPI instructions page, which allows customers to view the QR code. Max length: 5000.
  * `qr_code` - Expandable.
  """
  @type t :: %__MODULE__{}

  defstruct [:hosted_instructions_url, :qr_code]

  def expandable_fields, do: ["qr_code"]

  def __nested_fields__ do
    %{"qr_code" => {:resource, Stripe.Resources.UPIQRCode}}
  end
end
