require_relative '../lib/percentage'

percentage = Percentage.new(Rational(1, 8))

p percentage.kind_of?(Comparable)
p percentage.frozen?
p percentage > Percentage.new(Rational(1, 10))
p percentage > Rational(1, 10)

hash = Hash.new(0)
10.times { hash[percentage] += 1 }
p hash.count
p hash[percentage]

p Percentage.new(50) == Percentage.new(50)
p Percentage.new(50) == Percentage.new(Rational(1, 2))
p Percentage.new(50) == Percentage.new(BigDecimal('0.5'))
p Percentage.new(50) == Percentage.new(100)
p Percentage.new(50).eql?(Percentage.new(50))
p Percentage.new(50).eql?(Percentage.new(Rational(1, 2)))
p Percentage.new(50).eql?(Percentage.new(BigDecimal('0.5')))
p Percentage.new(50).eql?(Percentage.new(100))

begin
  Percentage.new(10) + 5
rescue TypeError => e
  p e.message
end

p -Percentage.new(Rational(1, 2))
p -Percentage.new(-Rational(1, 2))
p Percentage.new(Rational(1, 2)).positive?
p Percentage.new(-Rational(1, 2)).positive?
p Percentage.new(-Rational(1, 2)).negative?
p Percentage.new(Rational(1, 2)).negative?
p Percentage.new(Rational(1, 2)).inspect

p Percentage(10)
p Percentage(BigDecimal('17.5'))
p Percentage(Rational(100, 3))

p Percentage.change(2, 3)
p Percentage.change(0, 1)

p Rational(100, 3).to_percentage
p Rational(90).percent_of(100)
# TODO: Percentage can't be coerced into BigDecimal
# p Rational(90).percent_of(BigDecimal('15'))
p Rational(90).percent_of(Rational(150, 2))
p Rational(50).as_percentage_of(Rational(100))

p BigDecimal(90).to_percentage
p BigDecimal(90).percent_of(100)
# p BigDecimal(90).percent_of(BigDecimal('15'))
p BigDecimal(90).percent_of(Rational(150, 2))
# p BigDecimal('50.00').as_percentage_of(BigDecimal('100.00'))

p 10.to_percentage
p 10.percent
p 10.percent_of(100)
# p 10.percent_of(BigDecimal('15'))
p 10.percent_of(Rational(150, 2))
p 10.as_percentage_of(20)
