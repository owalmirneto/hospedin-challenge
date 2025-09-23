class Api::V1::InvoicesController < ApplicationController
  def create
    ucase = Payments::CreateByInvoiceFlow.call(adapter: Asaas::ProcessPayment, id: params[:id])

    if ucase.success?
      render json: ucase.invoice, status: :ok
    else
      render json: ucase.errors, status: :unprocessable_entity
    end
  end
end
