class CreateArchitectureDesignItems < ActiveRecord::Migration[6.1]
  def change
    create_table :architecture_design_items do |t|
      t.string :name
      t.references :architecture_design_category, index: {name: :category_id} ,null:false, foreign_key: true
      t.references :architecture_design, null: false, foreign_key: true

      t.timestamps
    end
  end
end
