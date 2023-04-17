class DeleteDescriptionOnBannerService < ActiveRecord::Migration[6.1]
  def change
    remove_column :banner_services, :description
  end
end
