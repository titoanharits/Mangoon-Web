class AddTextToCarousel < ActiveRecord::Migration[6.1]
  def change
    add_column :carousels, :text, :string
  end
end
