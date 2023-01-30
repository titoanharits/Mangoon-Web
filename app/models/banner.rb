class Banner < ApplicationRecord
	has_many_attached :images
	validate :image_upload_filetype

	# validates :title_text, :caption, presence: true

	def image_upload_filetype
		return unless images.attached?
		images.each do |image|
			unless image.content_type.in?(%w[image/jpg image/png image/jpeg])
				errors.add(:images, 'Gambar harus berformat .jpg/.png')
			end

			unless image.byte_size.in?(0..4.megabyte)
				errors.add(:images, 'Gambar harus lebih kecil dari 4MB')
			end
		end
	end
end
