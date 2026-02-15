#spleef.dah:_pop
# 临时对象出栈

data modify storage spleef.dah:io input set from storage spleef.dah:io rec[0]
data remove storage spleef.dah:io rec[0]
function spleef.dah:_proj