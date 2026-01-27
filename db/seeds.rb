require 'faker'

puts "Cleaning database..."
Order.destroy_all
Product.destroy_all
User.destroy_all
puts "Database cleaned!"

# Tworzymy konkretnego użytkownika Dave
puts "Creating Dave..."
dave = User.create!(
  email: "dave@gmail.com",
  password: "secret",
  password_confirmation: "secret"
)
puts "Created User: #{dave.email} (password: secret)"

# Tworzymy pozostałych użytkowników Fakerem
puts "Creating other users..."
users = [dave]
4.times do
  user = User.create!(
    email: Faker::Internet.unique.email,
    password: "password",
    password_confirmation: "password"
  )
  users << user
  puts "Created User: #{user.email}"
end

# Tworzymy produkty
puts "Creating products..."
categories = ["Electronics", "Furniture", "Clothing", "Books", "Toys"]
products = []

20.times do
  product = Product.create!(
    title: Faker::Commerce.product_name,
    description: Faker::Lorem.sentence(word_count: 10),
    price: Faker::Commerce.price(range: 50..3000),
    stock: rand(0..20),
    category: categories.sample,
    user: users.sample
  )
  products << product
  puts "Created Product: #{product.title} (#{product.category}) - Price: #{product.price} - Stock: #{product.stock}"
end

# Tworzymy zamówienia
puts "Creating orders..."
10.times do
  product = products.sample
  user = users.sample
  order = Order.create!(
    user: user,
    product: product,
    quantity: rand(1..5),
    status: ["pending", "completed", "shipped"].sample
  )
  puts "Created Order: #{order.quantity} x #{product.title} for #{user.email} - Status: #{order.status}"
end

puts "Seeding finished!"