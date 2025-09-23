class PagarMe::ProcessPayment
  def initialize(payment)
    @payment = payment
  end

  def call
    # I suppose here have some logic to process payment on PagarMe
    { gateway_payment_id: "pagarme_#{@payment}_#{SecureRandom.uuid}" }
  end
end
