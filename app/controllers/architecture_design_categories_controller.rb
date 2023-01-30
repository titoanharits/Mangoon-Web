class ArchitectureDesignCategoriesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_architecture_design_category, only: %i[ show edit update destroy ]

  # GET /architecture_design_categories or /architecture_design_categories.json
  def index
    @architecture_design_categories = ArchitectureDesignCategory.all
  end

  # GET /architecture_design_categories/1 or /architecture_design_categories/1.json
  def show
  end

  # GET /architecture_design_categories/new
  def new
    @architecture_design_category = ArchitectureDesignCategory.new
  end

  # GET /architecture_design_categories/1/edit
  def edit
  end

  # POST /architecture_design_categories or /architecture_design_categories.json
  def create
    @architecture_design_category = ArchitectureDesignCategory.new(architecture_design_category_params)
    if @architecture_design_category.save
      redirect_to architecture_design_categories_path, notice: "Data berhasil ditambah"
    else
      render :new, status: :bad_request
    end
  end

  # PATCH/PUT /architecture_design_categories/1 or /architecture_design_categories/1.json
  def update
    respond_to do |format|
      if @architecture_design_category.update(architecture_design_category_params)
        format.html { redirect_to architecture_design_categories_url(@architecture_design_category), notice: "Architecture design category was successfully updated." }
        format.json { render :show, status: :ok, location: @architecture_design_category }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @architecture_design_category.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /architecture_design_categories/1 or /architecture_design_categories/1.json
  def destroy
    @architecture_design_category.destroy

    respond_to do |format|
      format.html { redirect_to architecture_design_categories_url, notice: "Architecture design category was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_architecture_design_category
      @architecture_design_category = ArchitectureDesignCategory.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def architecture_design_category_params
      params.require(:architecture_design_category).permit!
    end
end
