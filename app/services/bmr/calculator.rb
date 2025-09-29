module Bmr
  class Calculator
    def initialize(patient:, formula:)
      @patient = patient
      @formula = FormulaFactory.build(formula)
    end

    def call
      @formula.calculate(@patient) # возвращает число
    end
  end
end
