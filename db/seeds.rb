# This file should contain all the record creation needed to seed the database with its default values.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

# To prevent duplicate data when running the seed command multiple times,
# destroy existing records first. The order is important due to dependencies.
puts "Destroying existing records..."
UserMembership.destroy_all
Membership.destroy_all
User.destroy_all

# Create User records
puts "Creating users..."
user_ringle = User.create!(name: '김링글')
user_tutor = User.create!(name: '박튜터')

# Create Membership records
puts "Creating membership types..."
basic_membership = Membership.create!(
  name: '베이직 멤버십',
  duration_days: 30,
  permissions: { learn: true, chat: false, analyze: false }
)

premium_membership = Membership.create!(
  name: '프리미엄 멤버십',
  duration_days: 60,
  permissions: { learn: true, chat: true, analyze: true }
)

# Assign a membership to a user
puts "Assigning a membership to a user..."
UserMembership.create!(
  user: user_ringle,
  membership: premium_membership,
  expires_at: Time.current + premium_membership.duration_days.days
)

puts "✅ Seed data created successfully!"