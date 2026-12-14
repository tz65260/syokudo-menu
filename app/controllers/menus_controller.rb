class MenusController < ApplicationController

  def index
    @products = Product.where(visible: true).order(position: :asc)

    if params[:category].present?
      @products = @products.where(category: params[:category])
    end

    if params[:keyword].present?
      @products = @products.where(
        "name LIKE ?",
        "%#{params[:keyword]}%"
      )

      if @products.empty?
        flash.now[:alert] = "⚠️該当する商品がありません"
      end
    end
  end

  def show
    @product = Product.find(params[:id])
  end

end