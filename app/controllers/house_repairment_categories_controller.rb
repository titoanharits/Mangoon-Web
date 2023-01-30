class HouseRepairmentCategoriesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_house_repairment_category, only: %i[ show edit update destroy ]

  # GET /house_repairment_categories or /house_repairment_categories.json
  def index
    @house_repairment_categories = HouseRepairmentCategory.all
  end

  # GET /house_repairment_categories/1 or /house_repairment_categories/1.json
  def show
  end

  # GET /house_repairment_categories/new
  def new
    @house_repairment_category = HouseRepairmentCategory.new
  end

  # GET /house_repairment_categories/1/edit
  def edit
  end

  # POST /house_repairment_categories or /house_repairment_categories.json
  def create
    @house_repairment_category = HouseRepairmentCategory.new(house_repairment_category_params)
    if @house_repairment_category.save
      redirect_to house_repairment_categories_path, notice: "Data berhasil ditambah"
    else
      render :new, status: :bad_request
    end
  end

  # PATCH/PUT /house_repairment_categories/1 or /house_repairment_categories/1.json
  def update
    respond_to do |format|
      if @house_repairment_category.update(house_repairment_category_params)
        format.html { redirect_to house_repairment_categories_url(@house_repairment_category), notice: "Architecture design category was successfully updated." }
        format.json { render :show, status: :ok, location: @house_repairment_category }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @house_repairment_category.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /house_repairment_categories/1 or /house_repairment_categories/1.json
  def destroy
    @house_repairment_category.destroy

    respond_to do |format|
      format.html { redirect_to house_repairment_categories_url, notice: "Architecture design category was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_house_repairment_category
      @house_repairment_category = HouseRepairmentCategory.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def house_repairment_category_params
      params.require(:house_repairment_category).permit!
    end
end
