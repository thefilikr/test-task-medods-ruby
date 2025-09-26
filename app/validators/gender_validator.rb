class GenderValidator < ActiveModel::EachValidator
  ALLOWED = %w[male female].freeze

  def validate_each(record, attribute, value)
    unless ALLOWED.include?(value)
      record.errors.add(attribute, "должен быть одним из: #{ALLOWED.join(', ')}")
    end
  end
end
