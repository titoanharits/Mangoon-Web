class CreateHouseRepairments < ActiveRecord::Migration[6.1]
  def change
    create_table :house_repairments do |t|
      t.string :name
      t.text :description
      t.bigint :price
      t.text :whatsapp_messages
      t.string :unit
      t.timestamps
    end
  end
end
