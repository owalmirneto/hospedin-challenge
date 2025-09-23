module Payments
  class CreateByInvoice < UseCaseBase
    required_attributes(:adapter)

    def call
      context.adapter.call(context.payment)
    end
  end
end
