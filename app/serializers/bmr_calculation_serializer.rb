class BmrCalculationSerializer < Blueprinter::Base
  identifier :id

  fields :patient_id, :formula, :calculated_at, :created_at, :updated_at

  field :result do |calculation, _options|
    calculation.result.to_f
  end
end
