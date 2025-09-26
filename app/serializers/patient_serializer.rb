class PatientSerializer < Blueprinter::Base
  identifier :id

  fields :first_name, :last_name, :middle_name, :birthday, :gender, :height, :weight

  view :with_doctors do
    association :doctors, blueprint: DoctorSerializer
  end
end
