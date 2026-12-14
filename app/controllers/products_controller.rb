class ProductsController < ApplicationController
  before_action :set_product, only: [:show, :edit, :update, :destroy]

  def index
    @products = Product.order(position: :asc)
  end

  def show
  end

  def new
    @product = Product.new
  end

  def create
    @product = Product.new(product_params)
    @product.position = Product.maximum(:position).to_i + 1
    
    if @product.save
  redirect_to products_path, notice: "🌟商品を登録しました"
else
  render :new, status: :unprocessable_entity
end
  end

  def edit
  end

  def update
  if @product.update(product_params)
    redirect_to products_path, status: :see_other, notice: "🌟商品を登録しました"
  else
    render :edit, status: :unprocessable_entity
  end
end

  def destroy
    @product.destroy
    redirect_to products_path, notice: "🗑商品を削除しました"
  end

  # 並び順を保存
  def sort
    params[:ids].each_with_index do |id, index|
      Product.find(id).update(position: index + 1)
    end

    head :ok
  end

  private

  def set_product
    @product = Product.find(params[:id])
  end

  def product_params
    params.require(:product).permit(
      :name,
      :price,
      :category,
      :image,
      :description,
      :visible
    )
  end
end