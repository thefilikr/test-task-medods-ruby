module FullNameable
  extend ActiveSupport::Concern

  included do
    validates :first_name, :last_name, presence: true
  end

  def full_name
    [last_name, first_name, middle_name].compact.join(" ")
  end
end
