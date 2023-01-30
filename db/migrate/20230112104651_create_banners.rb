class CreateBanners < ActiveRecord::Migration[6.1]
  def change
    create_table :banners do |t|
      t.string :title_text
      t.text :caption
      t.timestamps
    end
  end
end
