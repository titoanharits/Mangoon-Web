class BannerServicesController < ApplicationController
  before_action :authenticate_user!

  def index
    @banner_services = BannerService.all
  end

  def new
    @banner_service = BannerService.new
  end

  def create
    @banner_service = BannerService.new(banner_service_params)

    respond_to do |format|
      if @banner_service.save
        format.html { redirect_to BannerServices_path, notice: "Data Banner Service berhasil ditambahkan." }
      else
        format.html { render :new, status: :unprocessable_entity }
      end
    end
  end

  def edit
    @banner_service = BannerService.find(params[:id])
  end
  
  def destroy
    @banner_service = BannerService.find(params[:id])
    @banner_service.destroy

    respond_to do |format|
      format.html { redirect_to banner_services_path, notice: "Data Banner Service berhasil dihapus." }
    end
  end

  private
  
  # Only allow a list of trusted parameters through.
  def banner_service_params
    params.require(:banner_service).permit!
  end
end
