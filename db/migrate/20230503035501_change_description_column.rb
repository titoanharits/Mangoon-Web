class ChangeDescriptionColumn < ActiveRecord::Migration[6.1]
  def up
    change_column :interior_and_landscapes, :description, :text, limit: 700
    change_column :canopy_and_fences, :description, :text, limit: 700
    #Ex:- change_column("admin_users", "email", :string, :limit =>25)
  end
  def down
    change_column :interior_and_landscapes, :description, :string
    change_column :canopy_and_fences, :description, :string
    #Ex:- change_column("admin_users", "email", :string, :limit =>25)
  end
end
