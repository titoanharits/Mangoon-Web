class HouseDevelopmentItem < ApplicationRecord
	belongs_to :house_development
	belongs_to :house_development_category

	# validates :name, presence: true

	before_save do
		array = self.name.split(",").filter {|p| p.present?}.map {|p| p.strip }
		self.name = array.join(",")
	end
end
