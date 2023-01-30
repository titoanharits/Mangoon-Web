class ArchitectureDesignItem < ApplicationRecord
  belongs_to :architecture_design
  belongs_to :architecture_design_category

  # validates :name, presence: true

  before_save do
      array = self.name.split(",").filter {|p| p.present?}.map {|p| p.strip }
      self.name = array.join(",")
  end
end
