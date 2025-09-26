module Bmr
  module Formulas
    class HarrisBenedict < Base
      def calculate(patient)
        age = calculate_age(patient.birthday)

        if patient.gender == "male"
          88.362 + (13.397 * patient.weight) + (4.799 * patient.height) - (5.677 * age)
        else
          447.593 + (9.247 * patient.weight) + (3.098 * patient.height) - (4.330 * age)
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
