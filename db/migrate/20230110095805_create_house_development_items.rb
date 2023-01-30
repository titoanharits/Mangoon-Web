class CreateHouseDevelopmentItems < ActiveRecord::Migration[6.1]
  def change
    create_table :house_development_items do |t|
      t.string :name
      t.references :house_development_category, index: {name: :category_id} ,null:false, foreign_key: true
      t.references :house_development, null: false, foreign_key: true
      t.timestamps
    end
  end
end
