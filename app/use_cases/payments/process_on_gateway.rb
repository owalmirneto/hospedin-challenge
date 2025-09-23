module Payments
  class ProcessOnGateway < UseCaseBase
    required_attributes(:gateway_adapter)

    def call
      context.adapter.call(context.gateway_adapter)
    end
  end
end
