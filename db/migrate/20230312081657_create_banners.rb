class CreateBanners < ActiveRecord::Migration[6.1]
  def change
    create_table :banners do |t|
      t.string :title_text
      t.text :caption
      t.boolean :darker
      t.integer :darker_percent
      t.boolean :blur
      t.integer :blur_percent
      t.timestamps
    end
  end
end
