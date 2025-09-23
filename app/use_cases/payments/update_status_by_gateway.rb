module Payments
  class UpdateStatusByGateway < UseCaseBase
    required_attributes(:payment)

    def call
      return if context.payment.paid?

      context.payment.update!(payment_status_params)
    end

    private

    def payment_status_params
      { status: "paid" }
    end
  end
end
