module Api
  module V1
    class BmiCalculationsController < BaseController
      before_action :set_patient

      def create
        client = ExternalApi::BmiClient.new(
          weight: @patient.weight,
          height: @patient.height / 100.0 # если рост в см, переводим в метры
        )

        result = client.call
        render_resource(result, BmiSerializer)
      end

      private

      def set_patient
        @patient = Patient.find(params[:patient_id])
      end
    end
  end
end
