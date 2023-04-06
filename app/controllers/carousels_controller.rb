class CarouselsController < ApplicationController
  before_action :authenticate_user!

  def index
    @carousels = Carousel.all
  end

  def new
    @carousel = Carousel.new
  end
end
