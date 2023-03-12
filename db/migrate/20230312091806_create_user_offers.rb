class CreateUserOffers < ActiveRecord::Migration[6.1]
  def change
    create_table :user_offers do |t|
      t.string :name
      t.string :email
      t.string :whatsapp_number
      t.text :user_request
      t.timestamps
    end
  end
end
