class Doctor < ApplicationRecord
  include FullNameable
  include Filterable

  has_many :patient_doctors, dependent: :destroy
  has_many :patients, through: :patient_doctors

  validates :first_name, :last_name, presence: true

  scope :filter_by_first_name,  ->(name) { where("first_name ILIKE ?", "%#{name}%") }
  scope :filter_by_last_name,   ->(name) { where("last_name ILIKE ?", "%#{name}%") }
  scope :filter_by_middle_name, ->(name) { where("middle_name ILIKE ?", "%#{name}%") }
end
