class Api::V1::ClothingController < ApplicationController
    def index
      @clothes = Clothing.all
      render json: @clothes
    end
  
    def show
      @clothing = Clothing.find(params[:id])
      render json: @clothing
    end
  
    def create
      @clothing = Clothing.new(clothing_params)
      if @clothing.save
        render json: @clothing, status: :created
      else
        render json: @clothing.errors, status: :unprocessable_entity
      end
    end
  
    def update
      @clothing = Clothing.find(params[:id])
      if @clothing.update(clothing_params)
        render json: @clothing
      else
        render json: @clothing.errors, status: :unprocessable_entity
      end
    end
  
    def destroy
      @clothing = Clothing.find(params[:id])
      @clothing.destroy
      head :no_content
    end
  
    private
  
    def clothing_params
      params.require(:clothing).permit(:name, :category, :clothing_type)
    end
end