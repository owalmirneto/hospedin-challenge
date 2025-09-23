module Payments
  class UpdateStatusFlow < UseCaseBase::Flow
    transactional

    required_attributes(:adapter, :data)

    flow(
      Payments::FindByGatewayPayment,
      Payments::UpdateStatusByGateway,
      Subscriptions::ValidateByPayment
    )
  end
end
