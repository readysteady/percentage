require_relative '../lib/percentage'

percentage = Percentage.new(10)

p percentage.value
p percentage.to_i
p percentage.to_f
p percentage.to_s
p percentage.to_r
p percentage.to_d
p Percentage.new(0).zero?
p percentage.zero?
p Percentage.new(0).nonzero?
p percentage.nonzero?
p percentage + percentage
p percentage * percentage
p percentage.truncate
p percentage.truncate(2)
p percentage.scale(2)
