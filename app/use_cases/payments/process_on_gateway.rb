module Payments
  class ProcessOnGateway < UseCaseBase
    required_attributes(:gateway_adapter, :payment)

    def call
      context.gateway_adapter.call(context.payment)
    end
  end
end
