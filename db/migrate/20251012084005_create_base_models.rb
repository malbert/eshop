class CreateBaseModels < ActiveRecord::Migration[7.2]
  def change
    create_table :products do |t|
      t.string :name, null: false
      t.string :code, null: false
      t.float :price, null: false
      t.string :currency, null: false, default: "USD"
      t.timestamps null: false
    end

    create_table :users do |t|
      t.string :email, null: false
      t.timestamps null: false
    end

    create_table :carts do |t|
      t.uuid :cart_uuid, null: false
      t.timestamps null: false
    end

    create_table :cart_items do |t|
      t.references :cart, null: false, foreign_key: true
      t.references :product, null: false, foreign_key: true
      t.integer :quantity, null: false, default: 0
      t.timestamps null: false
    end

    create_table :orders do |t|
      t.references :user, null: false, foreign_key: true
      t.references :cart, null: false, foreign_key: true
      t.float :cart_total_price, null: true
      t.float :discount, null: true
      t.float :delivery_fee, null: true
    end
  end
end
