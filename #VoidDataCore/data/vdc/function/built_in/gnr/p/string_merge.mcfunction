# 不要直接执行这个函数
# 供调用的是 _string_merge
# inputs: sto(_){ str:["","" .. ] }
data modify storage _ b set from storage _ str[0]
function vdc:built_in/gnr/m.string_merge-2-serial with storage _
execute if data storage _ str[0] run function vdc:built_in/gnr/p/string_merge with storage _