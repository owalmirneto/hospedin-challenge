module Payments
  class CreateByInvoice < UseCaseBase
    required_attributes(:invoice)

    def call
      # create you payment here
    end
  end
end
