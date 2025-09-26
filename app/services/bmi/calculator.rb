module Bmi
  class Calculator
    def initialize(weight:, height:)
      @weight = weight.to_f
      @height = height.to_f
    end

    def call
      return nil if @weight <= 0 || @height <= 0

      {
        bmi: (@weight / (@height**2)).round(2),
        health: bmi_health_category(@weight, @height),
        healthy_bmi_range: "18.5 - 24.9"
      }
    end

    private

    def bmi_health_category(weight, height)
      bmi = weight / (height**2)
      case bmi
      when 0..18.4 then "Underweight"
      when 18.5..24.9 then "Normal weight"
      when 25..29.9 then "Overweight"
      else "Obese"
      end
    end
  end
end
