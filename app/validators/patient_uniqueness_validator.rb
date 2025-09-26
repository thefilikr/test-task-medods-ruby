class PatientUniquenessValidator < ActiveModel::Validator
  def validate(record)
    return if record.first_name.blank? || record.last_name.blank? || record.birthday.blank?

    existing = Patient.where(
      first_name: record.first_name,
      last_name:  record.last_name,
      middle_name: record.middle_name,
      birthday:   record.birthday
    ).where.not(id: record.id).exists?

    if existing
      record.errors.add(:base, "Пациент с таким ФИО и датой рождения уже существует")
    end
  end
end
