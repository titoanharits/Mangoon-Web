class CreateHouseDevelopments < ActiveRecord::Migration[6.1]
  def change
    create_table :house_developments do |t|
      t.string :name
      t.text :description
      t.bigint :price
      t.text :whatsapp_messages
      t.string :unit
      t.timestamps
    end
  end
end
