require "httparty"

module ExternalApi
  class BmiClient
    include HTTParty
    base_uri "https://bmicalculatorapi.vercel.app/api"

    def initialize(weight:, height:)
      @weight = weight
      @height = height
    end

    def call
      response = self.class.get("/bmi/#{@weight}/#{@height}")
      if response.success?
        parse_response(response)
      else
        raise StandardError, "Ошибка при запросе BMI API: #{response.code}"
      end
    rescue StandardError => e
      Bmi::Calculator.new(weight: @weight, height: @height).call
    end

    private

    def parse_response(response)
      body = JSON.parse(response.body)
      {
        bmi: body["bmi"].to_f.round(2),
        health: body["health"],
        healthy_bmi_range: body["healthy_bmi_range"]
      }
    end
  end
end
