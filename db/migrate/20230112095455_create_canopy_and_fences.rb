class CreateCanopyAndFences < ActiveRecord::Migration[6.1]
  def change
    create_table :canopy_and_fences do |t|
      t.string :name
      t.string :description
      t.string :whatsapp_messages
      t.references :canopy_and_fence_category, index: {name: :category_id} ,null:false, foreign_key: true
      t.bigint :price
      t.timestamps
    end
  end
end
