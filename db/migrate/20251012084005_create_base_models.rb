class CreateBaseModels < ActiveRecord::Migration[7.2]
  def change
    create_table :products do |t|
      t.string :name, null: false
      t.string :code, null: false
      t.float :unit_price, null: false
      t.string :currency, null: false, default: "USD"
      t.timestamps null: false
    end

    create_table :users do |t|
      t.string :email, null: false
      t.timestamps null: false
    end

    create_table :baskets do |t|
      t.uuid :uuid, null: false
      t.float :total_price, null: true
      t.float :discount, null: true
      t.float :delivery_fee, null: true
      t.timestamps null: false
    end

    create_table :basket_items do |t|
      t.references :basket, null: false, foreign_key: true
      t.references :product, null: false, foreign_key: true
      t.integer :quantity, null: false, default: 0
      t.timestamps null: false
    end
  end
end
