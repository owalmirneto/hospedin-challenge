module Payments
  class FindByGatewayPayment < UseCaseBase
    required_attributes(:data)

    def call
      context.payment = Payment.find_by!(gateway_payment_id: context.data[:id])
    rescue ActiveRecord::RecordNotFound
      context.fail!(status: :not_found)
    end
  end
end
