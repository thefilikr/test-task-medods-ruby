module Bmr
  module Formulas
    class MifflinStJeor < Base
      def calculate(patient)
        age = calculate_age(patient.birthday)

        if patient.gender == "male"
          10 * patient.weight + 6.25 * patient.height - 5 * age + 5
        else
          10 * patient.weight + 6.25 * patient.height - 5 * age - 161
        end
      end

      private

      def calculate_age(birthday)
        now = Date.today
        now.year - birthday.year - ((now.month > birthday.month || (now.month == birthday.month && now.day >= birthday.day)) ? 0 : 1)
      end
    end
  end
end
