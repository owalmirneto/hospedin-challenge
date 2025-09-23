module Invoices
  class Find < UseCaseBase
    required_attributes(:data)

    def call
      context.payment = Invoice.find_by!(id: context.id)
    rescue ActiveRecord::RecordNotFound
      context.fail!(status: :not_found)
    end
  end
end
