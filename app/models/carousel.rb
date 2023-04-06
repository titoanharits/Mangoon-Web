class Carousel < ApplicationRecord
	has_one_attached :image
	validates :name, presence: true, uniqueness: true

	validate :image_upload_filetype
  
	def image_upload_filetype
		return unless image.attached?
		
		unless image.content_type.in?(%w[image/jpg image/png image/jpeg])
			errors.add(:images, 'Gambar harus berformat .jpg/.png')
		end

		unless image.byte_size.in?(0..4.megabyte)
			errors.add(:images, 'Gambar harus lebih kecil dari 4MB')
		end
	end

  def names
    [
      "Desain Arsitektur",
      "Interior & Landscape",
      "Service Tukang",
      "Banugn & Renovasi",
      "Pagar & Kanopi"
    ]
  end

  private

  def check_name
    errors.add(:base, "Carousel has already present for that name.")
  end
end
