class Api::V1::ClosetController < ApplicationController
    def index
      render json: {
        count: Clothing.count,
        clothes: Clothing.all
      }
    end
end