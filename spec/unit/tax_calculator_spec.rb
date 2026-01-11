describe TaxCalculator do
  subject { described_class.new }

  describe '#calculate' do
    it 'correctly precesses case #1' do
      taxes = subject.calculate([
        OperationInfo.new(type: :buy, unit_cost: BigDecimal("10.0"), quantity: 100),
        OperationInfo.new(type: :sell, unit_cost: BigDecimal("15.0"), quantity: 50),
        OperationInfo.new(type: :sell, unit_cost: BigDecimal("15.00"), quantity: 50)
      ])

      expect(taxes).to match([
        have_attributes(tax: 0.0),
        have_attributes(tax: 0.0),
        have_attributes(tax: 0.0),
      ])
    end

    it 'correctly precesses case #2' do
      taxes = subject.calculate([
        OperationInfo.new(type: :buy, unit_cost: BigDecimal("10.00"), quantity: 10000),
        OperationInfo.new(type: :sell, unit_cost: BigDecimal("20.00"), quantity: 5000),
        OperationInfo.new(type: :sell, unit_cost: BigDecimal("5.00"), quantity: 5000)
      ])

      expect(taxes).to match([
        have_attributes(tax: 0.0),
        have_attributes(tax: 10000.0),
        have_attributes(tax: 0.0),
      ])
    end

    it 'correctly precesses case #1+#2' do
      taxes1 = subject.calculate([
        OperationInfo.new(type: :buy,  unit_cost: BigDecimal("10.00"), quantity: 100),
        OperationInfo.new(type: :sell, unit_cost: BigDecimal("15.00"), quantity: 50),
        OperationInfo.new(type: :sell, unit_cost: BigDecimal("15.00"), quantity: 50)
      ])

      expect(taxes1).to match([
        have_attributes(tax: 0.0),
        have_attributes(tax: 0.0),
        have_attributes(tax: 0.0),
      ])

      taxes2 = subject.calculate([
        OperationInfo.new(type: :buy,  unit_cost: BigDecimal("10.00"), quantity: 10000),
        OperationInfo.new(type: :sell, unit_cost: BigDecimal("20.00"), quantity: 5000),
        OperationInfo.new(type: :sell, unit_cost: BigDecimal("5.00"),  quantity: 5000)
      ])

      expect(taxes2).to match([
        have_attributes(tax: 0.0),
        have_attributes(tax: 10000.0),
        have_attributes(tax: 0.0),
      ])
    end

    it 'correctly precesses case #3' do
      taxes = subject.calculate([
        OperationInfo.new(type: :buy,  unit_cost: BigDecimal("10.00"), quantity: 10000),
        OperationInfo.new(type: :sell, unit_cost: BigDecimal("5.00"),  quantity: 5000),
        OperationInfo.new(type: :sell, unit_cost: BigDecimal("20.00"), quantity: 3000)
      ])

      expect(taxes).to match([
        have_attributes(tax: 0.0),
        have_attributes(tax: 0.0),
        have_attributes(tax: 1000.0),
      ])
    end

    it 'correctly precesses case #4' do
      taxes = subject.calculate([
        OperationInfo.new(type: :buy,  unit_cost: BigDecimal("10.00"), quantity: 10000),
        OperationInfo.new(type: :buy,  unit_cost: BigDecimal("25.00"), quantity: 5000),
        OperationInfo.new(type: :sell, unit_cost: BigDecimal("15.00"), quantity: 10000)
      ])

      expect(taxes).to match([
        have_attributes(tax: 0.0),
        have_attributes(tax: 0.0),
        have_attributes(tax: 0.0),
      ])
    end

    it 'correctly precesses case #5' do
      taxes = subject.calculate([
        OperationInfo.new(type: :buy,  unit_cost: BigDecimal("10.00"), quantity: 10000),
        OperationInfo.new(type: :buy,  unit_cost: BigDecimal("25.00"), quantity: 5000),
        OperationInfo.new(type: :sell, unit_cost: BigDecimal("15.00"), quantity: 10000),
        OperationInfo.new(type: :sell, unit_cost: BigDecimal("25.00"), quantity: 5000)
      ])

      expect(taxes).to match([
        have_attributes(tax: 0.0),
        have_attributes(tax: 0.0),
        have_attributes(tax: 0.0),
        have_attributes(tax: 10000.0),
      ])
    end

    it 'correctly precesses case #6' do
      taxes = subject.calculate([
        OperationInfo.new(type: :buy,  unit_cost: BigDecimal("10.00"), quantity: 10000),
        OperationInfo.new(type: :sell, unit_cost: BigDecimal("2.00"),  quantity: 5000),
        OperationInfo.new(type: :sell, unit_cost: BigDecimal("20.00"), quantity: 2000),
        OperationInfo.new(type: :sell, unit_cost: BigDecimal("20.00"), quantity: 2000),
        OperationInfo.new(type: :sell, unit_cost: BigDecimal("25.00"), quantity: 1000)
      ])

      expect(taxes).to match([
        have_attributes(tax: 0.0),
        have_attributes(tax: 0.0),
        have_attributes(tax: 0.0),
        have_attributes(tax: 0.0),
        have_attributes(tax: 3000.0),
      ])
    end

    it 'correctly precesses case #7' do
      taxes = subject.calculate([
        OperationInfo.new(type: :buy,  unit_cost: BigDecimal("10.00"), quantity: 10000),
        OperationInfo.new(type: :sell, unit_cost: BigDecimal("2.00"),  quantity: 5000),
        OperationInfo.new(type: :sell, unit_cost: BigDecimal("20.00"), quantity: 2000),
        OperationInfo.new(type: :sell, unit_cost: BigDecimal("20.00"), quantity: 2000),
        OperationInfo.new(type: :sell, unit_cost: BigDecimal("25.00"), quantity: 1000),
        OperationInfo.new(type: :buy,  unit_cost: BigDecimal("20.00"), quantity: 10000),
        OperationInfo.new(type: :sell, unit_cost: BigDecimal("15.00"), quantity: 5000),
        OperationInfo.new(type: :sell, unit_cost: BigDecimal("30.00"), quantity: 4350),
        OperationInfo.new(type: :sell, unit_cost: BigDecimal("30.00"), quantity: 650)
      ])

      expect(taxes).to match([
        have_attributes(tax: 0.0),
        have_attributes(tax: 0.0),
        have_attributes(tax: 0.0),
        have_attributes(tax: 0.0),
        have_attributes(tax: 3000.0),
        have_attributes(tax: 0.0),
        have_attributes(tax: 0.0),
        have_attributes(tax: 3700.0),
        have_attributes(tax: 0.0),
      ])
    end

    it 'correctly precesses case #8' do
      taxes = subject.calculate([
        OperationInfo.new(type: :buy,  unit_cost: BigDecimal("10.00"), quantity: 10000),
        OperationInfo.new(type: :sell, unit_cost: BigDecimal("50.00"), quantity: 10000),
        OperationInfo.new(type: :buy,  unit_cost: BigDecimal("20.00"), quantity: 10000),
        OperationInfo.new(type: :sell, unit_cost: BigDecimal("50.00"), quantity: 10000)
      ])

      expect(taxes).to match([
        have_attributes(tax: 0.0),
        have_attributes(tax: 80000.0),
        have_attributes(tax: 0.0),
        have_attributes(tax: 60000.0)
      ])
    end

    it 'correctly precesses case #9' do
      taxes = subject.calculate([
        OperationInfo.new(type: :buy,  unit_cost: BigDecimal("5000.00"),  quantity: 10),
        OperationInfo.new(type: :sell, unit_cost: BigDecimal("4000.00"),  quantity: 5),
        OperationInfo.new(type: :buy,  unit_cost: BigDecimal("15000.00"), quantity: 5),
        OperationInfo.new(type: :buy,  unit_cost: BigDecimal("4000.00"),  quantity: 2),
        OperationInfo.new(type: :buy,  unit_cost: BigDecimal("23000.00"), quantity: 2),
        OperationInfo.new(type: :sell, unit_cost: BigDecimal("20000.00"), quantity: 1),
        OperationInfo.new(type: :sell, unit_cost: BigDecimal("12000.00"), quantity: 10),
        OperationInfo.new(type: :sell, unit_cost: BigDecimal("15000.00"), quantity: 3)
      ])

      expect(taxes).to match([
        have_attributes(tax: 0.0),
        have_attributes(tax: 0.0),
        have_attributes(tax: 0.0),
        have_attributes(tax: 0.0),
        have_attributes(tax: 0.0),
        have_attributes(tax: 0.0),
        have_attributes(tax: 2000.0), # It might be mistake in the requirements
        have_attributes(tax: 2400.0)
      ])
    end
  end
end
