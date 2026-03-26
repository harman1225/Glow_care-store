class HomeController < ApplicationController
  def index
    @categories = Category.all

    if params[:category]
      @products = Product.where(category_id: params[:category]).page(params[:page]).per(4)
    else
      @products = Product.all.page(params[:page]).per(4)
    end
  end
end