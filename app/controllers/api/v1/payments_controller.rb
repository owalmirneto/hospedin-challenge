class Api::V1::PaymentsController < ApplicationController
  def create
    ucase = Payments::CreateByInvoiceFlow.call(adapter:, id: params[:id])

    if ucase.success?
      render json: ucase.invoice, status: :ok
    else
      render json: ucase.errors, status: :unprocessable_entity
    end
  end
end
