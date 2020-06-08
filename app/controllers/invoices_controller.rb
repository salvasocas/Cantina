class InvoicesController < ApplicationController
  before_action :set_invoice, only: [:show, :edit, :update, :destroy]

  def index
    @invoices = Invoice.all
  end

  def show
  end

  def new
    @invoice = Invoice.new
      @invoice.details.build
    p @invoice
    p @invoice.details[0]
  end

  def edit
  end

  def create
    @invoice = Invoice.new(invoice_params)
    if @invoice.save
      redirect_to @invoice, notice: 'Perfil creado satisfactoriamente'
    else
      render :new
    end
  end

  def update
    if @invoice.update(invoice_params)
      redirect_to @invoice, notice: 'Perfil actualizado satisfactoriamente'
    else
      render :edit
    end
  end

  def destroy
    @invoice.destroy
    redirect_to invoices_url, notice: 'Perfil eliminado satisfactoriamente'
  end

  private
    def set_invoice
      @invoice = Invoice.find(params[:id])
    end

    def invoice_params
      params.require(:invoice).permit(:date, :total, :user_id, details_attributes: [:product_price_per_unit, :product_quantity, :product_total, :product_id])
    end

end
