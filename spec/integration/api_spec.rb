require 'swagger_helper'

RSpec.describe 'API V1', type: :request do
  ##########################
  # Patients endpoints
  ##########################
  path '/api/v1/patients' do
    get 'Retrieves all patients' do
      tags 'Patients'
      produces 'application/json'
      parameter name: :first_name, in: :query, type: :string, required: false
      parameter name: :last_name, in: :query, type: :string, required: false
      parameter name: :birthday, in: :query, type: :string, format: :date, required: false
      parameter name: :gender, in: :query, type: :string, required: false

      response '200', 'patients found' do
        run_test!
      end
    end

    post 'Creates a patient' do
      tags 'Patients'
      consumes 'application/json'
      parameter name: :patient, in: :body, schema: {
        type: :object,
        properties: {
          first_name: { type: :string },
          last_name: { type: :string },
          middle_name: { type: :string },
          birthday: { type: :string, format: :date },
          gender: { type: :string },
          height: { type: :number },
          weight: { type: :number }
        },
        required: ['first_name', 'last_name', 'birthday', 'gender']
      }

      response '201', 'patient created' do
        run_test!
      end

      response '422', 'invalid request' do
        run_test!
      end
    end
  end

  path '/api/v1/patients/{id}' do
    parameter name: :id, in: :path, type: :integer, description: 'Patient ID'

    get 'Retrieves a patient' do
      tags 'Patients'
      produces 'application/json'

      response '200', 'patient found' do
        let(:id) { Patient.create(first_name: 'John', last_name: 'Doe', birthday: '2000-01-01', gender: 'male').id }
        run_test!
      end

      response '404', 'patient not found' do
        let(:id) { 0 }
        run_test!
      end
    end

    put 'Updates a patient' do
      tags 'Patients'
      consumes 'application/json'
      parameter name: :patient, in: :body, schema: {
        type: :object,
        properties: {
          first_name: { type: :string },
          last_name: { type: :string },
          middle_name: { type: :string },
          birthday: { type: :string, format: :date },
          gender: { type: :string },
          height: { type: :number },
          weight: { type: :number }
        }
      }

      response '200', 'patient updated' do
        let(:id) { Patient.create(first_name: 'John', last_name: 'Doe', birthday: '2000-01-01', gender: 'male').id }
        run_test!
      end

      response '422', 'invalid request' do
        let(:id) { Patient.create(first_name: 'John', last_name: 'Doe', birthday: '2000-01-01', gender: 'male').id }
        run_test!
      end
    end

    delete 'Deletes a patient' do
      tags 'Patients'

      response '204', 'patient deleted' do
        let(:id) { Patient.create(first_name: 'John', last_name: 'Doe', birthday: '2000-01-01', gender: 'male').id }
        run_test!
      end
    end
  end

  ##########################
  # BMR Calculations
  ##########################
  path '/api/v1/patients/{patient_id}/bmr_calculations' do
    parameter name: :patient_id, in: :path, type: :integer, description: 'Patient ID'

    get 'Lists BMR calculations' do
      tags 'BMRCalculations'
      produces 'application/json'

      response '200', 'BMR calculations retrieved' do
        let(:patient_id) { Patient.create(first_name: 'John', last_name: 'Doe', birthday: '2000-01-01', gender: 'male').id }
        run_test!
      end
    end

    post 'Creates a BMR calculation' do
      tags 'BMRCalculations'
      consumes 'application/json'
      parameter name: :formula, in: :body, schema: { type: :object, properties: { formula: { type: :string } }, required: ['formula'] }

      response '201', 'BMR calculation created' do
        let(:patient_id) { Patient.create(first_name: 'John', last_name: 'Doe', birthday: '2000-01-01', gender: 'male').id }
        let(:formula) { { formula: 'mifflin' } }
        run_test!
      end
    end
  end

  ##########################
  # BMI Calculations
  ##########################
  path '/api/v1/patients/{patient_id}/bmi_calculations' do
    parameter name: :patient_id, in: :path, type: :integer, description: 'Patient ID'

    post 'Creates a BMI calculation' do
      tags 'BMICalculations'
      produces 'application/json'

      response '200', 'BMI calculated' do
        let(:patient_id) { Patient.create(first_name: 'John', last_name: 'Doe', birthday: '2000-01-01', gender: 'male', height: 180, weight: 75).id }
        run_test!
      end
    end
  end

  ##########################
  # Doctors endpoints
  ##########################
  path '/api/v1/doctors' do
    get 'Retrieves all doctors' do
      tags 'Doctors'
      produces 'application/json'
      parameter name: :first_name, in: :query, type: :string, required: false
      parameter name: :last_name, in: :query, type: :string, required: false

      response '200', 'doctors found' do
        run_test!
      end
    end

    post 'Creates a doctor' do
      tags 'Doctors'
      consumes 'application/json'
      parameter name: :doctor, in: :body, schema: {
        type: :object,
        properties: {
          first_name: { type: :string },
          last_name: { type: :string },
          middle_name: { type: :string }
        },
        required: ['first_name', 'last_name']
      }

      response '201', 'doctor created' do
        run_test!
      end
    end
  end

  path '/api/v1/doctors/{id}' do
    parameter name: :id, in: :path, type: :integer, description: 'Doctor ID'

    get 'Retrieves a doctor' do
      tags 'Doctors'
      produces 'application/json'

      response '200', 'doctor found' do
        let(:id) { Doctor.create(first_name: 'Jane', last_name: 'Smith').id }
        run_test!
      end
    end

    put 'Updates a doctor' do
      tags 'Doctors'
      consumes 'application/json'
      parameter name: :doctor, in: :body, schema: {
        type: :object,
        properties: {
          first_name: { type: :string },
          last_name: { type: :string },
          middle_name: { type: :string }
        }
      }

      response '200', 'doctor updated' do
        let(:id) { Doctor.create(first_name: 'Jane', last_name: 'Smith').id }
        run_test!
      end
    end

    delete 'Deletes a doctor' do
      tags 'Doctors'

      response '204', 'doctor deleted' do
        let(:id) { Doctor.create(first_name: 'Jane', last_name: 'Smith').id }
        run_test!
      end
    end
  end
end

