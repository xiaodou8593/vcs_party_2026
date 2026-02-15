#vp_hunger:_next_prefix
# 转动结构前缀列表

data modify storage vp_hunger:io list_prefixs append from storage vp_hunger:io list_prefixs[0]
data remove storage vp_hunger:io list_prefixs[0]