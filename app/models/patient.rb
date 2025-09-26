class Patient < ApplicationRecord
  include FullNameable
  include Calculatable
  include Filterable

  has_many :patient_doctors, dependent: :destroy
  has_many :doctors, through: :patient_doctors
  has_many :bmr_calculations, dependent: :destroy

  validates :first_name, :last_name, :birthday, :gender, :height, :weight, presence: true
  validates :gender, gender: true
  validates :weight, positive_number: true
  validates :height, positive_number: true

  validates_with PatientUniquenessValidator

  scope :filter_by_gender, ->(gender) { where(gender: gender) }
  scope :filter_by_from,   ->(from)   { where("birthday >= ?", from) }
  scope :filter_by_to,     ->(to)     { where("birthday <= ?", to) }  

end
