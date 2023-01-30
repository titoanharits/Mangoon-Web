class CreateArchitectureDesignCategories < ActiveRecord::Migration[6.1]
  def change
    create_table :architecture_design_categories do |t|
      t.string :name

      t.timestamps
    end
  end
end
