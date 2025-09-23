class Api::V1::PaymentStatusesController < ApplicationController
  before_action :check_gateway_token!

  def create
    ucase = Payments::UpdateStatusFlow.call(adapter:, data: params[:data])

    head ucase.success? ? :ok : :unprocessable_entity
  end

  private

  def check_gateway_token!
    return if request.headers["X-Security-Signature-Token"] == "SuperSecretToken"

    head :unauthorized
  end


  def adapter
    case params[:gateway]
    when "asaas" then Asaas::ProcessPayment # Fake
    when "pagarme" then PagarMe::ProcessPayment # Fake
    else
      raise URI::InvalidURIError
    end
  end
end
