require_relative 'tax_info'

class TaxCalculator
  TAX_THRESHOLD = 20_000
  TAX_RATE = BigDecimal("0.2")

  def initialize
    @quantity = 0
    @avg_cost = BigDecimal(0)
    @loss = BigDecimal(0)
  end

  def calculate(operations)
    taxes = []

    operations.each do |operation|
      if operation.buy_type?
        @avg_cost = (@quantity * @avg_cost + operation.quantity * operation.unit_cost) / (@quantity + operation.quantity)
        @quantity += operation.quantity

        taxes << TaxInfo.new(tax: BigDecimal(0))
      elsif operation.sell_type?
        operation_amount = operation.quantity * operation.unit_cost
        profit = operation.quantity * (operation.unit_cost - @avg_cost) - @loss

        # noinspection RubyMismatchedVariableType
        @loss = [profit, 0].min.abs
        @quantity -= operation.quantity

        tax = operation_amount > TAX_THRESHOLD && profit.positive? ? profit * TAX_RATE : BigDecimal(0)
        taxes << TaxInfo.new(tax: tax)
      else
        raise 'Operation is not supported'
      end
    end

    taxes
  end
end
