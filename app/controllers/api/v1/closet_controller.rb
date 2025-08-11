class Api::V1::ClosetController < Api::BaseController
    def index
      render json: {
        count: Clothing.count,
        clothes: Clothing.all
      }
    end
end