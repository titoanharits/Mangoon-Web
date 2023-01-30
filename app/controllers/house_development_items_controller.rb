class HouseDevelopmentItemsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_house_development_item, only: %i[ show edit update destroy ]

  # GET /house_development_items or /house_development_items.json
  def index
    @house_development_items = HouseDevelopmentItem.all
  end

  # GET /house_development_items/1 or /house_development_items/1.json
  def show
  end

  # GET /house_development_items/new
  def new
    @house_development_item = HouseDevelopmentItem.new
  end

  # GET /house_development_items/1/edit
  def edit
  end

  # POST /house_development_items or /house_development_items.json
  def create
    @house_development_item = HouseDevelopmentItem.new(house_development_item_params)

    respond_to do |format|
      if @house_development_item.save
        format.html { redirect_to house_development_item_url(@house_development_item), notice: "House development item was successfully created." }
        format.json { render :show, status: :created, location: @house_development_item }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @house_development_item.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /house_development_items/1 or /house_development_items/1.json
  def update
    respond_to do |format|
      if @house_development_item.update(house_development_item_params)
        format.html { redirect_to house_development_item_url(@house_development_item), notice: "House development item was successfully updated." }
        format.json { render :show, status: :ok, location: @house_development_item }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @house_development_item.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /house_development_items/1 or /house_development_items/1.json
  def destroy
    @house_development_item.destroy

    respond_to do |format|
      format.html { redirect_to house_development_items_url, notice: "House development item was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_house_development_item
      @house_development_item = HouseDevelopmentItem.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def house_development_item_params
      params.fetch(:house_development_item, {})
    end
end
