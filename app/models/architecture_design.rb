class ArchitectureDesign < ApplicationRecord
  has_many :architecture_design_items, dependent: :destroy

  has_many_attached :images
  validate :image_upload_filetype

  validates :name, :description, :price, presence: true
  validates :price, numericality: true

  accepts_nested_attributes_for :architecture_design_items

  before_save do
    self.architecture_design_items = self.architecture_design_items.filter {|p| p.name.present?}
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
    if self.architecture_design_items.find_by(architecture_design_category_id: category_id)
      self.architecture_design_items.find_by(architecture_design_category_id: category_id).name.split(",")
    else
      []
    end
  end
end
