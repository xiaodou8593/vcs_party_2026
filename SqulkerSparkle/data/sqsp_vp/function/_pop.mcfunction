#sqsp_vp:_pop
# 临时对象出栈

data modify storage sqsp_vp:io input set from storage sqsp_vp:io rec[0]
data remove storage sqsp_vp:io rec[0]
function sqsp_vp:_proj