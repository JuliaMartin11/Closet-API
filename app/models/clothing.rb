class Clothing < ApplicationRecord
    enum category: {
      casual: 0,
      business_casual: 1,
      formal: 2,
      black_tie: 3,
      smart_casual: 4,
      party_wear: 5,
      active_leisure: 6
    }
  
    enum clothing_type: {
      top: 0,
      bottom: 1,
      dress: 2,
      bodysuit: 3
    }
  
    validates :name, presence: true
    validates :category, presence: true
    validates :clothing_type, presence: true
end
end