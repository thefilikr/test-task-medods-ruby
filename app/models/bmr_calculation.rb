class BmrCalculation < ApplicationRecord
  include Timestampable

  belongs_to :patient

  validates :formula, presence: true
  validates :result, numericality: { greater_than: 0 }
end
