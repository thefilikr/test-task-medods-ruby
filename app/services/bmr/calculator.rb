module Bmr
  class Calculator
    def initialize(patient:, formula:)
      @patient = patient
      @formula = FormulaFactory.build(formula)
    end

    def call
      result = @formula.calculate(@patient)
      @patient.bmr_calculations.create!(
        formula: @formula.name,
        result: result,
        calculated_at: Time.current
      )
    end
  end
end
