class HomeController < ApplicationController
  def index
  end

  def architecture_designs
    @architecture_designs = ArchitectureDesign.all
    @categories = ArchitectureDesignCategory.all
    render :template => "home/architecture_designs/index"
  end

  def development_and_repairments
    @house_repairments = HouseRepairment.all.order(:price)
    @house_repairment_categories = HouseRepairmentCategory.all
    @house_developments = HouseDevelopment.all.order(:price)
    @house_development_categories = HouseDevelopmentCategory.all
    render :template => "home/development_and_repairment/index"
  end

  def interior_and_landscapes
    @interior_and_landscape_categories = InteriorAndLandscapeCategory.all.limit(2)
    render :template => "home/interior_and_landscape/index"
  end

  def interior_and_landscape_details
    @interior_and_landscape = InteriorAndLandscape.find(params[:id])
    @breadcrumb = [
      {
        name: 'Interior & Landscape',
        url: home_interior_and_landscapes_path
      },
      {
        name: 'Details',
        url: nil
      }
    ]
    render :template => "home/interior_and_landscape/detail"
  end

  def fence_and_canopies
    @canopy_and_fence_categories = CanopyAndFenceCategory.all.limit(2)
    render :template => "home/fence_and_canopies/index"
  end

  def fence_and_canopy_details
    @fence_and_canopy = CanopyAndFence.find(params[:id])
    @breadcrumb = [
      {
        name: 'Pagar & Kanopi',
        url: home_fence_and_canopies_path
      },
      {
        name: 'Details',
        url: nil
      }
    ]
    render :template => "home/fence_and_canopies/detail"
  end

  def servis_tukang
    render :template => "home/servis_tukang/index"
  end

  def whatsapp
    redirect_to "https://wa.me/62#{params[:phone]}?text=#{params[:message]}"
  end
end
