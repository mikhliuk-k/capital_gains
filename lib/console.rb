class Console
  ROUND_PRECISION = 2

  def process_input(&block)
    while (line = gets&.chomp)
      operation_group = begin
        JSON.parse(line)
      rescue JSON::ParserError
        next
      end

      operation_groups = operation_group.map do |operation|
        OperationInfo.new(
          type: operation.fetch('operation').to_sym,
          unit_cost: BigDecimal(operation.fetch('unit-cost')),
          quantity: Integer(operation.fetch('quantity'))
        )
      end

      block.call(operation_groups)
    end
  end

  def print_output(taxes)
    puts taxes.map { { tax: it.tax.to_f.round(ROUND_PRECISION) } }.to_json
  end
end
