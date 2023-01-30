class CreateInteriorAndLandscapeCategories < ActiveRecord::Migration[6.1]
  def change
    create_table :interior_and_landscape_categories do |t|
      t.string :name
      t.timestamps
    end
  end
end
