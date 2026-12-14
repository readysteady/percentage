require_relative '../lib/percentage'

percentage = Percentage.new(Rational(1, 8))

p percentage.value
p percentage.to_i
p percentage.to_f
p percentage.to_s
p percentage.to_r
p percentage.to_d
p Percentage.new(Rational(0)).zero?
p percentage.zero?
p Percentage.new(Rational(0)).nonzero?
p percentage.nonzero?
p percentage + Percentage.new(10)
p percentage * Percentage.new(10)
p percentage.truncate
p Percentage.new(Rational(3141592, 100000000)).truncate(2)
p percentage.scale(2)
