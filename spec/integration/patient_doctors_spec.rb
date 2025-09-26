require 'swagger_helper'

RSpec.describe 'API V1 PatientDoctor Relations', type: :request do
  # Shared examples для получения списка связей
  shared_examples 'patient_doctor_list' do |parent_type|
    get "Lists all #{parent_type == :patient ? 'doctors for a patient' : 'patients for a doctor'}" do
      tags 'PatientDoctors'
      produces 'application/json'

      parameter name: :"#{parent_type}_id", in: :path, type: :integer, description: "#{parent_type.to_s.capitalize} ID"

      let!(:parent) do
        if parent_type == :patient
          Patient.create(first_name: 'John', last_name: 'Doe', birthday: '2000-01-01', gender: 'male')
        else
          Doctor.create(first_name: 'Jane', last_name: 'Smith')
        end
      end

      let!(:related) do
        if parent_type == :patient
          Doctor.create(first_name: 'Jane', last_name: 'Smith')
        else
          Patient.create(first_name: 'John', last_name: 'Doe', birthday: '2000-01-01', gender: 'male')
        end
      end

      let!(:relation) do
        PatientDoctor.create!(patient: (parent_type == :patient ? parent : related),
                              doctor:  (parent_type == :patient ? related : parent))
      end

      let(:"#{parent_type}_id") { parent.id }

      response '200', 'relations found' do
        run_test!
      end
    end
  end

  # Shared examples для создания связи
  shared_examples 'patient_doctor_create' do |parent_type|
    post "Creates a relation for #{parent_type}" do
      tags 'PatientDoctors'
      consumes 'application/json'

      parameter name: (parent_type == :patient ? :doctor_id : :patient_id), in: :body, schema: {
        type: :object,
        properties: {
          "#{parent_type == :patient ? 'doctor_id' : 'patient_id'}": { type: :integer }
        },
        required: ["#{parent_type == :patient ? 'doctor_id' : 'patient_id'}"]
      }

      let!(:parent) do
        if parent_type == :patient
          Patient.create(first_name: 'John', last_name: 'Doe', birthday: '2000-01-01', gender: 'male')
        else
          Doctor.create(first_name: 'Jane', last_name: 'Smith')
        end
      end

      let!(:related) do
        if parent_type == :patient
          Doctor.create(first_name: 'Jane', last_name: 'Smith')
        else
          Patient.create(first_name: 'John', last_name: 'Doe', birthday: '2000-01-01', gender: 'male')
        end
      end

      let(:"#{parent_type}_id") { parent.id }
      let(:body) { { "#{parent_type == :patient ? 'doctor_id' : 'patient_id'}": related.id } }

      response '201', 'relation created' do
        run_test!
      end
    end
  end

  # Shared examples для ошибки создания (422)
  shared_examples 'patient_doctor_create_error' do |parent_type|
    post "Fails to create relation for #{parent_type}" do
      tags 'PatientDoctors'
      consumes 'application/json'

      parameter name: (parent_type == :patient ? :doctor_id : :patient_id), in: :body, schema: {
        type: :object,
        properties: {
          "#{parent_type == :patient ? 'doctor_id' : 'patient_id'}": { type: :integer }
        },
        required: ["#{parent_type == :patient ? 'doctor_id' : 'patient_id'}"]
      }

      let!(:parent) do
        if parent_type == :patient
          Patient.create(first_name: 'John', last_name: 'Doe', birthday: '2000-01-01', gender: 'male')
        else
          Doctor.create(first_name: 'Jane', last_name: 'Smith')
        end
      end

      let(:"#{parent_type}_id") { parent.id }
      let(:body) { { "#{parent_type == :patient ? 'doctor_id' : 'patient_id'}": nil } }

      response '422', 'invalid request' do
        run_test!
      end
    end
  end

  # Shared examples для удаления связи
  shared_examples 'patient_doctor_delete' do |parent_type|
    delete "Deletes a relation for #{parent_type}" do
      tags 'PatientDoctors'

      parameter name: :"#{parent_type}_id", in: :path, type: :integer, description: "#{parent_type.to_s.capitalize} ID"
      parameter name: :id, in: :path, type: :integer, description: 'Relation ID'

      let!(:parent) do
        if parent_type == :patient
          Patient.create(first_name: 'John', last_name: 'Doe', birthday: '2000-01-01', gender: 'male')
        else
          Doctor.create(first_name: 'Jane', last_name: 'Smith')
        end
      end

      let!(:related) do
        if parent_type == :patient
          Doctor.create(first_name: 'Jane', last_name: 'Smith')
        else
          Patient.create(first_name: 'John', last_name: 'Doe', birthday: '2000-01-01', gender: 'male')
        end
      end

      let!(:relation) do
        PatientDoctor.create!(patient: (parent_type == :patient ? parent : related),
                              doctor:  (parent_type == :patient ? related : parent))
      end

      let(:"#{parent_type}_id") { parent.id }
      let(:id) { relation.id }

      response '204', 'relation deleted' do
        run_test!
      end
    end
  end

  # Применяем shared_examples для пациента
  path '/api/v1/patients/{patient_id}/patient_doctors' do
    include_examples 'patient_doctor_list', :patient
    include_examples 'patient_doctor_create', :patient
    include_examples 'patient_doctor_create_error', :patient
  end

  path '/api/v1/patients/{patient_id}/patient_doctors/{id}' do
    include_examples 'patient_doctor_delete', :patient
  end

  # Применяем shared_examples для доктора
  path '/api/v1/doctors/{doctor_id}/patient_doctors' do
    include_examples 'patient_doctor_list', :doctor
    include_examples 'patient_doctor_create', :doctor
    include_examples 'patient_doctor_create_error', :doctor
  end

  path '/api/v1/doctors/{doctor_id}/patient_doctors/{id}' do
    include_examples 'patient_doctor_delete', :doctor
  end
end
