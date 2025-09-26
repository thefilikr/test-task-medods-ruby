module Calculatable
  extend ActiveSupport::Concern

  def bmi
    return nil if height.nil? || weight.nil? || height.zero?
    (weight / (height.to_f / 100)**2).round(2)
  end

  def age
    return nil unless birthday
    now = Time.zone.today
    now.year - birthday.year - ((now.month > birthday.month || (now.month == birthday.month && now.day >= birthday.day)) ? 0 : 1)
  end
end
