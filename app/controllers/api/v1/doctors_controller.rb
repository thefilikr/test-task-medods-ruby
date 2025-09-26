module Api
  module V1
    class DoctorsController < BaseController
      before_action :set_doctor, only: [:show, :update, :destroy]

      def index
        doctors = DoctorQuery.new(filter_params).call
        pagy, records = pagy(doctors)
        render_collection(records, DoctorSerializer, pagy)
      end

      def show
        render_resource(@doctor, DoctorSerializer)
      end

      def create
        doctor = Doctor.new(doctor_params)
        if doctor.save
          render_resource(doctor, DoctorSerializer, status: :created)
        else
          render_errors(doctor.errors.full_messages)
        end
      end

      def update
        if @doctor.update(doctor_params)
          render_resource(@doctor, DoctorSerializer)
        else
          render_errors(@doctor.errors.full_messages)
        end
      end


      def destroy
        @doctor.destroy
        head :no_content
      end

      private

      def set_doctor
        @doctor = Doctor.find(params[:id])
      end

      def doctor_params
        params.require(:doctor).permit(:first_name, :last_name, :middle_name)
      end

      def filter_params
        params.permit(:first_name, :last_name)
      end
    end
  end
end
