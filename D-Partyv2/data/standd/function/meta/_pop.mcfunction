#standd:meta/_pop
# 临时对象出栈

data modify storage standd:io input set from storage standd:io rec[0]
data remove storage standd:io rec[0]
function standd:meta/_proj