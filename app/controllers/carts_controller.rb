class CartsController < ApplicationController
  def show
    @cart = session[:cart] || {}
    @products = Product.find(@cart.keys)
  end

  def add
    session[:cart] ||= {}
    id = params[:id].to_s

    if session[:cart][id]
      session[:cart][id] += 1
    else
      session[:cart][id] = 1
    end

    redirect_to cart_path, notice: "Product added to cart"
  end

  def remove
    session[:cart]&.delete(params[:id].to_s)
    redirect_to cart_path, notice: "Removed from cart"
  end

  def update
    qty = params[:quantity].to_i
    id = params[:id].to_s

    if qty > 0
      session[:cart][id] = qty
    else
      session[:cart]&.delete(id)
    end

    redirect_to cart_path
  end
end