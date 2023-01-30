class HouseDevelopment < ApplicationRecord
  has_many :house_development_items, dependent: :destroy

	has_many_attached :images
	validate :image_upload_filetype

	validates :name, :description, :price, presence: true
	validates :price, numericality: true

	accepts_nested_attributes_for :house_development_items

	before_save do
	self.house_development_items = self.house_development_items.filter {|p| p.name.present?}
	end

	def image_upload_filetype
		return unless images.attached?
		images.each do |image|
			unless image.content_type.in?(%w[image/jpg image/png image/jpeg])
				errors.add(:images, 'Gambar harus berformat .jpg/.png')
			end

			unless image.byte_size.in?(0..2.megabyte)
				errors.add(:images, 'Gambar harus lebih kecil dari 2MB')
			end
		end
	end

	def items_by_category(category_id)
		if self.house_development_items.find_by(house_development_category_id: category_id)	
			self.house_development_items.find_by(house_development_category_id: category_id).name.split(",")
		else
			[]
		end
	end
end
