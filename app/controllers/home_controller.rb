class HomeController < ApplicationController
  def index
    @banners = Banner.all
    @faqs = Faq.all
  end

  def developer
  end

  def investment
  end

  def service_solution
    render :template => "home/service_solution/index"
  end

  def architecture_designs
    @architecture_designs = ArchitectureDesign.all
    @categories = ArchitectureDesignCategory.all
    render :template => "home/service_solution/architecture_designs/index"
  end

  def development_and_repairments
    @house_repairments = HouseRepairment.all
    @house_repairment_categories = HouseRepairmentCategory.all
    @house_developments = HouseDevelopment.all
    @house_development_categories = HouseDevelopmentCategory.all
    render :template => "home/service_solution/development_and_repairment/index"
  end

  def interior_and_landscapes
    @interior_and_landscape_categories = InteriorAndLandscapeCategory.all
    render :template => "home/service_solution/interior_and_landscape/index"
  end

  def interior_and_landscape_details
    @interior_and_landscape = InteriorAndLandscape.find(params[:id])
    render :template => "home/service_solution/interior_and_landscape/detail"
  end

  def fence_and_canopies
    render :template => "home/service_solution/fence_and_canopies/index"
  end

  def fence_and_canopy_details
    @fence_and_canopy = CanopyAndFence.find(params[:id])
    render :template => "home/service_solution/fence_and_canopies/detail"
  end

  def servis_tukang
    render :template => "home/service_solution/servis_tukang/index"
  end

  def whatsapp
    redirect_to "https://wa.me/62#{params[:phone]}?text=#{params[:message]}"
  end
end
