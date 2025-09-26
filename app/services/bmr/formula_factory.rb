# app/services/bmr/formula_factory.rb
module Bmr
  class FormulaFactory
    FORMULAS = {
      "mifflin_st_jeor" => Bmr::Formulas::MifflinStJeor,
      "harris_benedict" => Bmr::Formulas::HarrisBenedict
    }.freeze

    def self.build(name)
      klass = FORMULAS[name.to_s.downcase]
      raise ArgumentError, "Неизвестная формула: #{name}" unless klass

      klass.new
    end
  end
end
