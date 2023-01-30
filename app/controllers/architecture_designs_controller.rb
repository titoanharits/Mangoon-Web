class ArchitectureDesignsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_variables, only: [:create, :new]

  def index
    @architecture_designs = ArchitectureDesign.all()
  end

  def show
    @architecture_design = ArchitectureDesign.find(params[:id])
  end

  def new
    @architecture_design = ArchitectureDesign.new
    @architecture_design_categories.each do |category|
      @architecture_design.architecture_design_items.new({architecture_design_category_id: category.id})
    end
  end

  def edit
    @architecture_design = ArchitectureDesign.find(params[:id])
  end

  def create
    @architecture_design = ArchitectureDesign.new(architecture_design_params)

    if @architecture_design.save
      redirect_to architecture_designs_path, notice: "Data berhasil ditambah"
    else
      render :new, status: :bad_request
    end
  end

  def update
    @architecture_design = ArchitectureDesign.find(params[:id])
    # @architecture_design.build_architecture_design_items
    if @architecture_design.update(architecture_design_params)
      redirect_to architecture_designs_path, notice: "Data berhasil diupdate"
    else
      render :edit, status: :bad_request
    end
  end

  def destroy
    @architecture_design = ArchitectureDesign.find(params[:id])
    @architecture_design.destroy

    redirect_to architecture_designs_url, notice: "Data berhasil dihapus"
  end

  private
  def set_variables
    @architecture_design_categories = ArchitectureDesignCategory.all
  end
  def architecture_design_params
    # params.require(:architecture_design).permit(:name, :description, :whatsapp_messages, :price, architecture_design_item_attributes: [:id, :name, :architecture_design_id, :architecture_design_category_id])
    params.require(:architecture_design).permit!
  end
end
