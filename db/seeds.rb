# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

# Clear existing data
Clothing.destroy_all

# Seed clothing data
clothing_items = [
  # Casual wear
  { name: "White Cotton T-Shirt", category: "casual", clothing_type: "top" },
  { name: "Blue Jeans", category: "casual", clothing_type: "bottom" },
  { name: "Sneakers", category: "casual", clothing_type: "bottom" },
  { name: "Hoodie", category: "casual", clothing_type: "top" },
  { name: "Summer Sundress", category: "casual", clothing_type: "dress" },
  { name: "Denim Jacket", category: "casual", clothing_type: "top" },
  { name: "Yoga Pants", category: "casual", clothing_type: "bottom" },
  
  # Business casual
  { name: "Button-Down Shirt", category: "business_casual", clothing_type: "top" },
  { name: "Khaki Chinos", category: "business_casual", clothing_type: "bottom" },
  { name: "Blazer", category: "business_casual", clothing_type: "top" },
  { name: "Midi Skirt", category: "business_casual", clothing_type: "bottom" },
  { name: "Wrap Dress", category: "business_casual", clothing_type: "dress" },
  { name: "Cardigan", category: "business_casual", clothing_type: "top" },
  { name: "Loafers", category: "business_casual", clothing_type: "bottom" },
  
  # Formal wear
  { name: "White Dress Shirt", category: "formal", clothing_type: "top" },
  { name: "Black Suit Pants", category: "formal", clothing_type: "bottom" },
  { name: "Little Black Dress", category: "formal", clothing_type: "dress" },
  { name: "Suit Jacket", category: "formal", clothing_type: "top" },
  { name: "Pencil Skirt", category: "formal", clothing_type: "bottom" },
  { name: "Oxford Shoes", category: "formal", clothing_type: "bottom" },
  { name: "Silk Blouse", category: "formal", clothing_type: "top" },
  
  # Black tie
  { name: "Tuxedo Shirt", category: "black_tie", clothing_type: "top" },
  { name: "Tuxedo Pants", category: "black_tie", clothing_type: "bottom" },
  { name: "Evening Gown", category: "black_tie", clothing_type: "dress" },
  { name: "Bow Tie", category: "black_tie", clothing_type: "top" },
  { name: "Patent Leather Shoes", category: "black_tie", clothing_type: "bottom" },
  { name: "Cocktail Dress", category: "black_tie", clothing_type: "dress" },
  
  # Smart casual
  { name: "Polo Shirt", category: "smart_casual", clothing_type: "top" },
  { name: "Dark Wash Jeans", category: "smart_casual", clothing_type: "bottom" },
  { name: "Sweater", category: "smart_casual", clothing_type: "top" },
  { name: "A-Line Dress", category: "smart_casual", clothing_type: "dress" },
  { name: "Ankle Boots", category: "smart_casual", clothing_type: "bottom" },
  { name: "Trench Coat", category: "smart_casual", clothing_type: "top" },
  
  # Party wear
  { name: "Sequin Top", category: "party_wear", clothing_type: "top" },
  { name: "Leather Pants", category: "party_wear", clothing_type: "bottom" },
  { name: "Party Dress", category: "party_wear", clothing_type: "dress" },
  { name: "Crop Top", category: "party_wear", clothing_type: "top" },
  { name: "Mini Skirt", category: "party_wear", clothing_type: "bottom" },
  { name: "High Heels", category: "party_wear", clothing_type: "bottom" },
  { name: "Bodycon Dress", category: "party_wear", clothing_type: "dress" },
  
  # Active leisure
  { name: "Athletic Tank Top", category: "active_leisure", clothing_type: "top" },
  { name: "Leggings", category: "active_leisure", clothing_type: "bottom" },
  { name: "Sports Bra", category: "active_leisure", clothing_type: "bodysuit" },
  { name: "Running Shorts", category: "active_leisure", clothing_type: "bottom" },
  { name: "Workout Dress", category: "active_leisure", clothing_type: "dress" },
  { name: "Track Jacket", category: "active_leisure", clothing_type: "top" },
  { name: "Athletic Bodysuit", category: "active_leisure", clothing_type: "bodysuit" },
  { name: "Compression Top", category: "active_leisure", clothing_type: "top" }
]

# Create clothing items
clothing_items.each do |item|
  Clothing.find_or_create_by!(item)
end

puts "Created #{Clothing.count} clothing items!"
puts "Categories: #{Clothing.distinct.pluck(:category).join(', ')}"
puts "Types: #{Clothing.distinct.pluck(:clothing_type).join(', ')}"
