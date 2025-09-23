module Payments
  class ChooseGatewayByInvoice < UseCaseBase
    required_attributes(:invoice)

    def call
      context.gateway_adapter =
        case context.invoice.customer.main_gateway
        when :assas then Asaas::ProcessPayment
        when :pagarme then PagarMe::ProcessPayment
        else
          raise StandardError, "Invalid gateway"
        end
    end
  end
end
