class HouseRepairmentItemsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_house_repairment_item, only: %i[ show edit update destroy ]

  # GET /house_repairment_items or /house_repairment_items.json
  def index
    @house_repairment_items = HouseRepairmentItem.all
  end

  # GET /house_repairment_items/1 or /house_repairment_items/1.json
  def show
  end

  # GET /house_repairment_items/new
  def new
    @house_repairment_item = HouseRepairmentItem.new
  end

  # GET /house_repairment_items/1/edit
  def edit
  end

  # POST /house_repairment_items or /house_repairment_items.json
  def create
    @house_repairment_item = HouseRepairmentItem.new(house_repairment_item_params)

    respond_to do |format|
      if @house_repairment_item.save
        format.html { redirect_to house_repairment_item_url(@house_repairment_item), notice: "House repairments item was successfully created." }
        format.json { render :show, status: :created, location: @house_repairment_item }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @house_repairment_item.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /house_repairment_items/1 or /house_repairment_items/1.json
  def update
    respond_to do |format|
      if @house_repairment_item.update(house_repairment_item_params)
        format.html { redirect_to house_repairment_item_url(@house_repairment_item), notice: "House repairments item was successfully updated." }
        format.json { render :show, status: :ok, location: @house_repairment_item }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @house_repairment_item.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /house_repairment_items/1 or /house_repairment_items/1.json
  def destroy
    @house_repairment_item.destroy

    respond_to do |format|
      format.html { redirect_to house_repairment_items_url, notice: "House repairments item was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_house_repairment_item
      @house_repairment_item = HouseRepairmentItem.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def house_repairment_item_params
      params.fetch(:house_repairment_item, {})
    end
end
