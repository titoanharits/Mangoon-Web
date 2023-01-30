class HouseDevelopmentsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_variables, only: [:create, :new]

  def index
    @house_developments = HouseDevelopment.all()
  end

  def show
    @house_development = HouseDevelopment.find(params[:id])
  end

  def new
    @house_development = HouseDevelopment.new
    @house_development_categories.each do |category|
      @house_development.house_development_items.new({house_development_category_id: category.id})
    end
  end

  def edit
    @house_development = HouseDevelopment.find(params[:id])
  end

  def create
    @house_development = HouseDevelopment.new(house_development_params)

    if @house_development.save
      redirect_to house_developments_path, notice: "Data berhasil ditambah"
    else
      render :new, status: :bad_request
    end
  end

  def update
    @house_development = HouseDevelopment.find(params[:id])
    # @house_development.build_house_development_items
    if @house_development.update(house_development_params)
      redirect_to house_developments_path, notice: "Data berhasil diupdate"
    else
      render :edit, status: :bad_request
    end
  end

  def destroy
    @house_development = HouseDevelopment.find(params[:id])
    @house_development.destroy

    redirect_to house_developments_url, notice: "Data berhasil dihapus"
  end

  private
  def set_variables
    @house_development_categories = HouseDevelopmentCategory.all
  end
  def house_development_params
    # params.require(:house_development).permit(:name, :description, :whatsapp_messages, :price, house_development_item_attributes: [:id, :name, :house_development_id, :house_development_category_id])
    params.require(:house_development).permit!
  end
end
