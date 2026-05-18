#vp_jsfs:_pop
# 临时对象出栈

data modify storage vp_jsfs:io input set from storage vp_jsfs:io rec[0]
data remove storage vp_jsfs:io rec[0]
function vp_jsfs:_proj