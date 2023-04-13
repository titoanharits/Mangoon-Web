class CreateBannerServices < ActiveRecord::Migration[6.1]
  def change
    create_table :banner_services do |t|
      t.string :name
      t.text :description
      
      t.timestamps
    end
  end
end
