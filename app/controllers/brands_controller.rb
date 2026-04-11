class BrandsController < ApplicationController
  before_action :set_brand, only: %i[ show edit update destroy ]

  def index
    @brands = Brand.all
  end

  def show
  end

  def new
    @brand = Brand.new
  end

  def edit
  end

  def create
    @brand = Brand.new(brand_params)

    if @brand.save
      redirect_to @brand, notice: "Brand was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @brand.update(brand_params)
      redirect_to @brand, notice: "Brand was successfully updated.", status: :see_other
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @brand.destroy!

    redirect_to brands_path, notice: "Brand was successfully destroyed.", status: :see_other
  end

  private
    def set_brand
      @brand = Brand.find(params.expect(:id))
    end

    def brand_params
      params.expect(brand: [ :description, :title ])
    end
end
