module Bmr
  module Formulas
    class Base
      def name
        self.class.name.demodulize.underscore
      end

      def calculate(patient)
        raise NotImplementedError, "#{self.class.name} должен реализовать метод #calculate"
      end
    end
  end
end
