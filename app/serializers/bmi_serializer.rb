class BmiSerializer < Blueprinter::Base
  fields :bmi, :health, :healthy_bmi_range
end
