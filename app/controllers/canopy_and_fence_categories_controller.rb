class CanopyAndFenceCategoriesController < ApplicationController
  before_action :set_canopy_and_fence_category, only: %i[ show edit update destroy ]

  # GET /canopy_and_fence_categories or /canopy_and_fence_categories.json
  def index
    @canopy_and_fence_categories = CanopyAndFenceCategory.all
  end

  # GET /canopy_and_fence_categories/1 or /canopy_and_fence_categories/1.json
  def show
  end

  # GET /canopy_and_fence_categories/new
  def new
    @canopy_and_fence_category = CanopyAndFenceCategory.new
  end

  # GET /canopy_and_fence_categories/1/edit
  def edit
  end

  # POST /canopy_and_fence_categories or /canopy_and_fence_categories.json
  def create
    @canopy_and_fence_category = CanopyAndFenceCategory.new(canopy_and_fence_category_params)

    respond_to do |format|
      if @canopy_and_fence_category.save
        format.html { redirect_to canopy_and_fence_category_url(@canopy_and_fence_category), notice: "Canopy and fence category was successfully created." }
        format.json { render :show, status: :created, location: @canopy_and_fence_category }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @canopy_and_fence_category.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /canopy_and_fence_categories/1 or /canopy_and_fence_categories/1.json
  def update
    respond_to do |format|
      if @canopy_and_fence_category.update(canopy_and_fence_category_params)
        format.html { redirect_to canopy_and_fence_category_url(@canopy_and_fence_category), notice: "Canopy and fence category was successfully updated." }
        format.json { render :show, status: :ok, location: @canopy_and_fence_category }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @canopy_and_fence_category.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /canopy_and_fence_categories/1 or /canopy_and_fence_categories/1.json
  def destroy
    @canopy_and_fence_category.destroy

    respond_to do |format|
      format.html { redirect_to canopy_and_fence_categories_url, notice: "Canopy and fence category was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_canopy_and_fence_category
      @canopy_and_fence_category = CanopyAndFenceCategory.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def canopy_and_fence_category_params
      params.fetch(:canopy_and_fence_category, {})
    end
end
