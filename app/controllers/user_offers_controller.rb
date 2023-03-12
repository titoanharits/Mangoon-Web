class UserOffersController < ApplicationController
  before_action :authenticate_user!, only: :index
  before_action :set_user_offer, only: %i[ show edit update destroy ]

  # GET /user_offers or /user_offers.json
  def index
    @user_offers = UserOffer.all
  end

  def whatsapp
    redirect_to "https://wa.me/62#{params[:phone]}?text=#{params[:message]}"
  end

  # GET /user_offers/1 or /user_offers/1.json
  def show
  end

  # GET /user_offers/new
  def new
    @user_offer = UserOffer.new
    render layout: "public_form"
  end

  # GET /user_offers/1/edit
  def edit
  end

  # POST /user_offers or /user_offers.json
  def create
    @user_offer = UserOffer.new(user_offer_params)

    respond_to do |format|
      if @user_offer.save
        format.html { redirect_to new_user_offer_path, notice: "Permintaanmu sudah terkirim" }
      else
        format.html { render :new, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /user_offers/1 or /user_offers/1.json
  def destroy
    @user_offer.destroy

    respond_to do |format|
      format.html { redirect_to user_offers_url, notice: "User offer was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_user_offer
      @user_offer = UserOffer.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def user_offer_params
      params.require(:user_offer).permit!
    end
end
