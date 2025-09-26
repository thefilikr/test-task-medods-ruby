class PositiveNumberValidator < ActiveModel::EachValidator
  def validate_each(record, attribute, value)
    if value.nil? || value <= 0
      record.errors.add(attribute, "должен быть положительным числом")
    end
  end
end
