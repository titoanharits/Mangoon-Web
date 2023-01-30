class CanopyAndFencesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_canopy_and_fence, only: %i[ show edit update destroy ]

  # GET /canopy_and_fences or /canopy_and_fences.json
  def index
    @canopy_and_fences = CanopyAndFence.all
  end

  # GET /canopy_and_fences/1 or /canopy_and_fences/1.json
  def show
  end

  # GET /canopy_and_fences/new
  def new
    @canopy_and_fence = CanopyAndFence.new
    @canopy_and_fence_categories = CanopyAndFenceCategory.all
  end

  # GET /canopy_and_fences/1/edit
  def edit
    @canopy_and_fence_categories = CanopyAndFenceCategory.all
  end

  # POST /canopy_and_fences or /canopy_and_fences.json
  def create
    @canopy_and_fence = CanopyAndFence.new(canopy_and_fence_params)

    respond_to do |format|
      if @canopy_and_fence.save
        format.html { redirect_to canopy_and_fences_path, notice: "Data produk layanan Interior dan Desain berhasil ditambahkan." }
        format.json { render :show, status: :created, location: @canopy_and_fence }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @canopy_and_fence.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /canopy_and_fences/1 or /canopy_and_fences/1.json
  def update
    respond_to do |format|
      if @canopy_and_fence.update(canopy_and_fence_params)
        format.html { redirect_to canopy_and_fence_url(@canopy_and_fence), notice: "Data produk layanan Interior dan Desain berhasil diupdate." }
        format.json { render :show, status: :ok, location: @canopy_and_fence }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @canopy_and_fence.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /canopy_and_fences/1 or /canopy_and_fences/1.json
  def destroy
    @canopy_and_fence.destroy

    respond_to do |format|
      format.html { redirect_to canopy_and_fences_url, notice: "Data produk layanan Interior dan Desain berhasil dihapus." }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_canopy_and_fence
      @canopy_and_fence = CanopyAndFence.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def canopy_and_fence_params
      params.require(:canopy_and_fence).permit!
    end
end
