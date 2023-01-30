class HouseRepairmentsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_variables, only: [:create, :new]

  def index
    @house_repairments = HouseRepairment.all()
  end

  def show
    @house_repairment = HouseRepairment.find(params[:id])
  end

  def new
    @house_repairment = HouseRepairment.new
    @house_repairment_categories.each do |category|
      @house_repairment.house_repairment_items.new({house_repairment_category_id: category.id})
    end
  end

  def edit
    @house_repairment = HouseRepairment.find(params[:id])
  end

  def create
    @house_repairment = HouseRepairment.new(house_repairment_params)

    if @house_repairment.save
      redirect_to house_repairments_path, notice: "Data berhasil ditambah"
    else
      render :new, status: :bad_request
    end
  end

  def update
    @house_repairment = HouseRepairment.find(params[:id])
    # @house_repairment.build_house_repairment_items
    if @house_repairment.update(house_repairment_params)
      redirect_to house_repairments_path, notice: "Data berhasil diupdate"
    else
      render :edit, status: :bad_request
    end
  end

  def destroy
    @house_repairment = HouseRepairment.find(params[:id])
    @house_repairment.destroy

    redirect_to house_repairments_url, notice: "Data berhasil dihapus"
  end

  private
  def set_variables
    @house_repairment_categories = HouseRepairmentCategory.all
  end
  def house_repairment_params
    # params.require(:house_repairment).permit(:name, :description, :whatsapp_messages, :price, house_repairment_item_attributes: [:id, :name, :house_repairment_id, :house_repairment_category_id])
    params.require(:house_repairment).permit!
  end
end
