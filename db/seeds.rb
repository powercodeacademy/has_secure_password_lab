
User.destroy_all

users = [
  {
    name: "Ada Lovelace",
    password: "password123",
    password_confirmation: "password123"
  },
  {
    name: "Grace Hopper",
    password: "debugging42",
    password_confirmation: "debugging42"
  },
  {
    name: "Katherine Johnson",
    password: "orbit2026",
    password_confirmation: "orbit2026"
  },
  {
    name: "Margaret Hamilton",
    password: "apollo11",
    password_confirmation: "apollo11"
  },
  {
    name: "Dorothy Vaughan",
    password: "fortran99",
    password_confirmation: "fortran99"
  }
]

users.each do |user_data|
  User.create!(user_data)
end

puts "Seeded #{User.count} users."