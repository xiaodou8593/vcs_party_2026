#vp_hunger:items/powder_rod/_loot
# 获得火药钓竿掉落物实例
# 输入执行位置
# 输出entity @e[tag=result,limit=1]

function vp_hunger:items/powder_rod/_gain
tag @e[tag=result] remove result
summon item ~ ~ ~ {Tags:["result"],Item:{id:"minecraft:glass",count:1b}}
data modify entity @e[tag=result,limit=1] Item set from storage vp_hunger:io result