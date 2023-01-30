class CreateInteriorAndLandscapes < ActiveRecord::Migration[6.1]
  def change
    create_table :interior_and_landscapes do |t|
      t.string :name
      t.string :description
      t.string :whatsapp_messages
      t.references :interior_and_landscape_category, index: {name: :category_id} ,null:false, foreign_key: true
      t.bigint :price
      t.timestamps
    end
  end
end
