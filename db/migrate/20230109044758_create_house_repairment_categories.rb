class CreateHouseRepairmentCategories < ActiveRecord::Migration[6.1]
  def change
    create_table :house_repairment_categories do |t|
      t.string :name
      
      t.timestamps
    end
  end
end
