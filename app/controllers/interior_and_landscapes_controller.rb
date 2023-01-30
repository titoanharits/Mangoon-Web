class InteriorAndLandscapesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_interior_and_landscape, only: %i[ show edit update destroy ]

  # GET /interior_and_landscapes or /interior_and_landscapes.json
  def index
    @interior_and_landscapes = InteriorAndLandscape.all
  end

  # GET /interior_and_landscapes/1 or /interior_and_landscapes/1.json
  def show
  end

  # GET /interior_and_landscapes/new
  def new
    @interior_and_landscape = InteriorAndLandscape.new
    @interior_and_landscape_categories = InteriorAndLandscapeCategory.all
  end

  # GET /interior_and_landscapes/1/edit
  def edit
    @interior_and_landscape_categories = InteriorAndLandscapeCategory.all
  end

  # POST /interior_and_landscapes or /interior_and_landscapes.json
  def create
    @interior_and_landscape = InteriorAndLandscape.new(interior_and_landscape_params)

    respond_to do |format|
      if @interior_and_landscape.save
        format.html { redirect_to interior_and_landscapes_path, notice: "Data produk layanan Interior dan Desain berhasil ditambahkan." }
        format.json { render :show, status: :created, location: @interior_and_landscape }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @interior_and_landscape.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /interior_and_landscapes/1 or /interior_and_landscapes/1.json
  def update
    respond_to do |format|
      if @interior_and_landscape.update(interior_and_landscape_params)
        format.html { redirect_to interior_and_landscape_url(@interior_and_landscape), notice: "Data produk layanan Interior dan Desain berhasil diupdate." }
        format.json { render :show, status: :ok, location: @interior_and_landscape }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @interior_and_landscape.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /interior_and_landscapes/1 or /interior_and_landscapes/1.json
  def destroy
    @interior_and_landscape.destroy

    respond_to do |format|
      format.html { redirect_to interior_and_landscapes_url, notice: "Data produk layanan Interior dan Desain berhasil dihapus." }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_interior_and_landscape
      @interior_and_landscape = InteriorAndLandscape.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def interior_and_landscape_params
      params.require(:interior_and_landscape).permit!
    end
end
