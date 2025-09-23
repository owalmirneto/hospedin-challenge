class Asaas::ProcessPayment
  def initialize(payment)
    @payment = payment
  end

  def call
    # I suppose here have some logic to process payment on Asaas
    { gateway_payment_id: "asaas_#{@payment}_#{SecureRandom.uuid}" }
  end
end
