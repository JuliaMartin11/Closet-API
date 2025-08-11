class CreateClothings < ActiveRecord::Migration[8.0]
  def change
    create_table :clothings do |t|
      t.string :name
      t.integer :category
      t.integer :clothing_type

      t.timestamps
    end
  end
end
