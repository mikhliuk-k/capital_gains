require_relative 'boot'

console = Console.new
tax_calculator = TaxCalculator.new

console.process_input do |operation_group|
  taxes = tax_calculator.calculate(operation_group)
  console.print_output(taxes)
end
