class DoctorQuery < BaseQuery
  def call
    Doctor.filter(params)
  end

  private

  def default_relation
    Doctor.all
  end
end
