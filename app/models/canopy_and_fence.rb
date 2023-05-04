class CanopyAndFence < ApplicationRecord
  belongs_to :canopy_and_fence_category
  has_many_attached :images
	validate :image_upload_filetype

	validates :name, :description, :price, presence: true
	validates :price, numericality: true
	validates_length_of :description, :maximum => 700

	def self.fences
		CanopyAndFence.joins(:canopy_and_fence_category).where(canopy_and_fence_category: {
			name: 'Pagar'
		})
	end

	def self.canopies
		CanopyAndFence.joins(:canopy_and_fence_category).where(canopy_and_fence_category: {
			name: 'Kanopi'
		})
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
end
