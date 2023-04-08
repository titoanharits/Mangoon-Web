class CarouselsController < ApplicationController
  before_action :authenticate_user!

  def index
    @carousels = Carousel.all
  end

  def new
    @carousel = Carousel.new
  end

  def create
    @carousel = Carousel.new(carousel_params)

    respond_to do |format|
      if @carousel.save
        format.html { redirect_to carousels_path, notice: "Data Banner berhasil ditambahkan." }
      else
        format.html { render :new, status: :unprocessable_entity }
      end
    end
  end

  def edit
    @carousel = Carousel.find(params[:id])
  end
  
  def destroy
    @carousel = Carousel.find(params[:id])
    @carousel.destroy

    respond_to do |format|
      format.html { redirect_to carousels_path, notice: "Data Carousel berhasil dihapus." }
    end
  end

  private
  
  # Only allow a list of trusted parameters through.
  def carousel_params
    params.require(:carousel).permit!
  end
end
