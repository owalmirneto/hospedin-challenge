module Payments
  class CreateByInvoiceFlow < UseCaseBase::Flow
    transactional

    required_attributes(:id)

    flow(
      Invoices::Find,
      Payments::ChooseGatewayByInvoice,
      Payments::CreateByInvoice, # fake
      Payments::ProcessOnGateway # fake
    )
  end
end
