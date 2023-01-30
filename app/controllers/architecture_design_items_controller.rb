class ArchitectureDesignItemsController < ApplicationController
  before_action :authenticate_user!

  def index

  end

  def new
    @architecture_design = ArchitectureDesign.find(params[:architecture_design_id])
    @architecture_design_item = @architecture_design.architecture_design_items.build
  end

  def create
    @architecture_design_item = ArchitectureDesignItem.new(architecture_design_item_params)

    if @architecture_design_item.save
      redirect_to @architecture_design_item, notice: "Data berhasil ditambah"
    else
      render :new, status: :bad_request
    end
  end

  private
  def architecture_design_item_params
    params.require(:architecture_design_item).permit!
  end
end
