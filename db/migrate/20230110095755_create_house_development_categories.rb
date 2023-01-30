class CreateHouseDevelopmentCategories < ActiveRecord::Migration[6.1]
  def change
    create_table :house_development_categories do |t|
      t.string :name

      t.timestamps
    end
  end
end
