class OperationInfo
  attr_reader :type
  attr_reader :unit_cost
  attr_reader :quantity

  def initialize(type:, unit_cost:, quantity:)
    @type = type
    @unit_cost = unit_cost
    @quantity = quantity
  end

  def buy_type?
    @type == :buy
  end

  def sell_type?
    @type == :sell
  end
end
