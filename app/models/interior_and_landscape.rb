class InteriorAndLandscape < ApplicationRecord
	belongs_to :interior_and_landscape_category
  has_many_attached :images
  has_many_attached :rab_images
	validate :image_upload_filetype

	validates :name, :description, :price, presence: true
	validates :price, numericality: true
	validates_length_of :description, :maximum => 700


	def image_upload_filetype
		return unless images.attached?
		images.each do |image|
			unless image.content_type.in?(%w[image/jpg image/png image/jpeg])
				errors.add(:images, 'Gambar harus berformat .jpg/.png')
			end

			unless image.byte_size.in?(0..4.megabyte)
				errors.add(:images, 'Gambar harus lebih kecil dari 2MB')
			end
		end
	end
end
