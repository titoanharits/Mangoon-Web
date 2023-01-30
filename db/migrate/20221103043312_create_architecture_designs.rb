class CreateArchitectureDesigns < ActiveRecord::Migration[6.1]
  def change
    create_table :architecture_designs do |t|
      t.string :name
      t.text :description
      t.bigint :price
      t.text :whatsapp_messages
      t.string :unit
      # t.attachment :image

      t.timestamps
    end
  end
end
