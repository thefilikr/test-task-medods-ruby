module Pagination
  extend ActiveSupport::Concern

  def pagy_metadata(pagy)
    {
      page: pagy.page,            
      per_page: pagy.vars[:limit],
      pages: pagy.pages,          
      count: pagy.count           
    }
  end
end
