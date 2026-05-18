#dictator:_pop
# 临时对象出栈

data modify storage dictator:io input set from storage dictator:io rec[0]
data remove storage dictator:io rec[0]
function dictator:_proj