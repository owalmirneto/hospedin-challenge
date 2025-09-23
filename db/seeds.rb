ActiveRecord::Base.transaction do
  next unless Rails.env.development?

  puts "🚀 Seed started..."

  puts "* Create products"
  pms = Product.pms.create!(name: "Sistema Hoteleiro")
  motor = Product.motor.create!(name: "Motor de Reservas")
  channel = Product.channel.create!(name: "Gestor de Canais")

  puts "* Create plans"
  Plan.create!(name: "Jade", rooms: 10, price_cents: 5990)
  rubi = Plan.create!(name: "Rubi", rooms: 20, price_cents: 7990)
  Plan.create!(name: "Safira", rooms: 30, price_cents: 9990)
  Plan.create!(name: "Esmeralda", rooms: 50, price_cents: 13990)
  Plan.create!(name: "Pérola", rooms: 80, price_cents: 19990)
  Plan.create!(name: "Diamante", rooms: 100, price_cents: 23990)
  Plan.create!(name: "Opala", rooms: 130, price_cents: 27990)
  Plan.create!(name: "Turquesa", rooms: 150, price_cents: 31990)
  Plan.create!(name: "Topázio", rooms: 200, price_cents: 39990)
  plus = Plan.create!(name: "Modulo Plus", extra: true, price_cents: 3990)
  financeiro = Plan.create!(name: "Modulo Financeiro", extra: true, price_cents: 2990)

  puts "* Relate products and plans"
  Plan.where(extra: false).find_each do |plan|
    PlanProduct.create!(plan:, product: pms)
    PlanProduct.create!(plan:, product: motor)
    PlanProduct.create!(plan:, product: channel)
  end

  puts "* Create customers"
  walmir = Customer.create!(name: "Walmir Neto", email_address: "walmir@walmir.dev")
  walmir.invoices.pending.create!(
    items_attributes: [
      { itemable: rubi, price_cents: rubi.price_cents },
      { itemable: plus, price_cents: plus.price_cents },
      { itemable: financeiro, price_cents: financeiro.price_cents }
    ],
    payments_attributes: [
      {
        total_amount_cents: rubi.price_cents + plus.price_cents + financeiro.price_cents
      }
    ]
  )

  Subscription.create!(
    customer: walmir,
    payment: walmir.payments.first,
    trial_start_at: Time.current,
    start_at: rubi.trial_period_days.days.from_now,
    expires_at: Plan::DEFAULT_PERIOD_DAYS.days.from_now
  )

  Customer.create!(name: "Pedro Meneghetti", email_address: "pedro.meneghetti@hospedin.com")

  puts "✅ Seed finished successfully"
end
