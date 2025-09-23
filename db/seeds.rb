ActiveRecord::Base.transaction do
  next unless Rails.env.development?

  puts "🚀 Seed started..."

  puts "* Create products"
  Product.pms.create!(name: "Sistema Hoteleiro")
  Product.motor.create!(name: "Motor de Reservas")
  Product.channel.create!(name: "Gestor de Canais")

  puts "* Create customers"
  Customer.create!(name: "Walmir Neto", email_address: "walmir@walmir.dev")
  Customer.create!(name: "Pedro Meneghetti", email_address: "pedro.meneghetti@hospedin.com")

  puts "✅ Seed finished successfully"
end
