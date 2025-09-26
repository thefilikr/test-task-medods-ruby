module Api
  module V1
    class BaseController < ApplicationController
      include Pagination
      include Pagy::Backend
      include RenderHelper
    end
  end
end
