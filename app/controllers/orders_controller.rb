class OrdersController < ApplicationController
  before_action :authenticate_user!

  def new
    @cart = session[:cart] || {}
    @items = @cart.map { |id, qty| [Product.find(id), qty] }
  end

  def create
    cart = session[:cart] || {}
    order = current_user.orders.create!(status: 'pending', total: 0)
    total = 0
    cart.each do |id, qty|
      product = Product.find(id)
      order.order_items.create!(product: product, quantity: qty, unit_price: product.price)
      total += product.price * qty
    end
    order.update!(total: total)
    session[:cart] = {}
    redirect_to order, notice: 'Order placed!'
  end

  def index
    @orders = current_user.orders.order(created_at: :desc)
  end

  def show
    @order = current_user.orders.find(params[:id])
  end
end