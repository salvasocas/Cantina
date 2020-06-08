class DetailsController < ApplicationController
  before_action :set_detail, only: [:show, :edit, :update, :destroy]

  def index
    @details = Detail.all
  end

  def show
  end

  def new
    @detail = Detail.new
  end

  def edit
  end

  def create
    @detail = Detail.new(detail_params)
    if @detail.save
      redirect_to @detail, notice: 'Perfil creado satisfactoriamente'
    else
      render :new
    end
  end

  def update
    if @detail.update(detail_params)
      redirect_to @detail, notice: 'Perfil actualizado satisfactoriamente'
    else
      render :edit
    end
  end

  def destroy
    @detail.destroy
    redirect_to details_url, notice: 'Perfil eliminado satisfactoriamente'
  end

  private
    def set_detail
      @detail = Detail.find(params[:id])
    end

    def detail_params
      params.require(:detail).permit(:product_price_per_unit, :product_quantity, :product_total, :invoice_id, #:product_id)
    end

end