class HouseDevelopmentCategoriesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_house_development_category, only: %i[ show edit update destroy ]

  # GET /house_development_categories or /house_development_categories.json
  def index
    @house_development_categories = HouseDevelopmentCategory.all
  end

  # GET /house_development_categories/1 or /house_development_categories/1.json
  def show
  end

  # GET /house_development_categories/new
  def new
    @house_development_category = HouseDevelopmentCategory.new
  end

  # GET /house_development_categories/1/edit
  def edit
  end

  # POST /house_development_categories or /house_development_categories.json
  def create
    @house_development_category = HouseDevelopmentCategory.new(house_development_category_params)
    if @house_development_category.save
      redirect_to house_development_categories_path, notice: "Data berhasil ditambah"
    else
      render :new, status: :bad_request
    end
  end

  # PATCH/PUT /house_development_categories/1 or /house_development_categories/1.json
  def update
    respond_to do |format|
      if @house_development_category.update(house_development_category_params)
        format.html { redirect_to house_development_categories_url(@house_development_category), notice: "Architecture design category was successfully updated." }
        format.json { render :show, status: :ok, location: @house_development_category }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @house_development_category.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /house_development_categories/1 or /house_development_categories/1.json
  def destroy
    @house_development_category.destroy

    respond_to do |format|
      format.html { redirect_to house_development_categories_url, notice: "Architecture design category was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_house_development_category
      @house_development_category = HouseDevelopmentCategory.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def house_development_category_params
      params.require(:house_development_category).permit!
    end
end
