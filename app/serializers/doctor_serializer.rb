class DoctorSerializer < Blueprinter::Base
  identifier :id

  fields :first_name, :last_name, :middle_name, :created_at, :updated_at

  field :patients_count do |doctor, _options|
    doctor.patients.size
  end
end
