class CreateCanopyAndFenceCategories < ActiveRecord::Migration[6.1]
  def change
    create_table :canopy_and_fence_categories do |t|
      t.string :name
      t.timestamps
    end
  end
end
