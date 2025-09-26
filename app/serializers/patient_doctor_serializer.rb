class PatientDoctorSerializer < Blueprinter::Base
  identifier :id

  association :patient, blueprint: PatientSerializer
  association :doctor, blueprint: DoctorSerializer
end
