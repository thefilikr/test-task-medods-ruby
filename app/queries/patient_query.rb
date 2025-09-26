class PatientQuery < BaseQuery
  def call
    Patient.filter(params)
  end

  private

  def default_relation
    Patient.all
  end
end
