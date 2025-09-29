module Api
  module V1
    class BmrCalculationsController < BaseController
      before_action :set_patient

      def index
        bmr_calculations = @patient.bmr_calculations.order(calculated_at: :desc)
        pagy, records = pagy(bmr_calculations)
        render_collection(records, BmrCalculationSerializer, pagy) 
      end

      def create
        formula = params.require(:formula)
        calculator = Bmr::Calculator.new(patient: @patient, formula: formula)
        result = calculator.call

        bmr_record = @patient.bmr_calculations.create!(
          formula: formula,
          result: result,
          calculated_at: Time.current
        )
        render_resource(bmr_record, BmrCalculationSerializer, status: :created)
      end


      private

      def set_patient
        @patient = Patient.find(params[:patient_id])
      end
    end
  end
end
