class BaseQuery
  attr_reader :params, :relation

  def initialize(relation = nil, params = {})
    @relation = relation || default_relation
    @params   = params || {}
  end

  def call
    raise NotImplementedError, "#{self.class.name} должен реализовать метод #call"
  end

  private

  def default_relation
    raise NotImplementedError, "#{self.class.name} должен реализовать метод #default_relation"
  end
end
