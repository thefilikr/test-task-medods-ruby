module Api
  module V1
    class PatientsController < BaseController
      before_action :set_patient, only: [:show, :update, :destroy]

      def index
        patients = PatientQuery.new(filter_params).call
        pagy, records = pagy(patients)
        render_collection(records, PatientSerializer, pagy)
      end

      def show
        render_resource(@patient, PatientSerializer, view: :with_doctors)
      end

      def create
        patient = Patient.new(patient_params)
        if patient.save
          render_resource(patient, PatientSerializer, status: :created)
        else
          render_errors(patient.errors.full_messages)
        end
      end

      def update
        if @patient.update(patient_params)
          render_resource(@patient, PatientSerializer)
        else
          render_errors(@patient.errors.full_messages)
        end
      end


      def destroy
        @patient.destroy
        head :no_content
      end

      private

      def set_patient
        @patient = Patient.find(params[:id])
      end

      def patient_params
        params.require(:patient).permit(:first_name, :last_name, :middle_name, :birthday, :gender, :height, :weight)
      end

      def filter_params
        params.permit(:first_name, :last_name, :birthday, :gender)
      end
    end
  end
end
