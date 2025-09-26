module Api
  module V1
    class PatientDoctorsController < BaseController
      before_action :set_patient, if: -> { params[:patient_id].present? }
      before_action :set_doctor, if: -> { params[:doctor_id].present? }

      def index
        if @patient
          records_scope = @patient.patient_doctors.includes(:doctor)
        elsif @doctor
          records_scope = @doctor.patient_doctors.includes(:patient)
        else
          records_scope = PatientDoctor.all.includes(:patient, :doctor)
        end

        pagy_obj, records = pagy(records_scope)
        render_collection(records, PatientDoctorSerializer, pagy_obj)
      end


      def create
        if @patient
          relation = @patient.patient_doctors.build(doctor_id: params[:doctor_id])
        elsif @doctor
          relation = @doctor.patient_doctors.build(patient_id: params[:patient_id])
        else
          return render_errors(["Нужно указать patient_id или doctor_id"])
        end

        if relation.save
          render_resource(relation, PatientDoctorSerializer, status: :created)
        else
          render_errors(relation.errors.full_messages)
        end
      end

      def destroy
        relation = PatientDoctor.find(params[:id])
        relation.destroy
        head :no_content
      end

      private

      def set_patient
        @patient = Patient.find(params[:patient_id])
      end

      def set_doctor
        @doctor = Doctor.find(params[:doctor_id])
      end
    end
  end
end
