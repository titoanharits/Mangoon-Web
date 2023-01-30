class HouseRepairmentItem < ApplicationRecord
	belongs_to :house_repairment
	belongs_to :house_repairment_category

	# validates :name, presence: true

	before_save do
		array = self.name.split(",").filter {|p| p.present?}.map {|p| p.strip }
		self.name = array.join(",")
	end
end
