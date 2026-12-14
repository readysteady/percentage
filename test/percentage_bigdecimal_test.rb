require_relative '../lib/percentage'

percentage = Percentage.new(BigDecimal('0.175'))

p percentage.value
p percentage.to_i
p percentage.to_f
p percentage.to_s
p percentage.to_r
p percentage.to_d
p Percentage.new(BigDecimal(0)).zero?
p percentage.zero?
p Percentage.new(BigDecimal(0)).nonzero?
p percentage.nonzero?
p percentage + Percentage.new(BigDecimal('0.025'))
p percentage * Percentage.new(10)
p percentage * BigDecimal('99.00')
p percentage.truncate
p Percentage.new(BigDecimal('0.03141592')).truncate(2)
p percentage.scale(2)
