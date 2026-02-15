#colorful_memory:_pop
# 临时对象出栈

data modify storage colorful_memory:io input set from storage colorful_memory:io rec[0]
data remove storage colorful_memory:io rec[0]
function colorful_memory:_proj