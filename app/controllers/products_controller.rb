class ProductsController < ApplicationController
  def index
  end
end

# teste
class ProductsController < ApplicationController
  def index
    @products = Product.all
  end
end
