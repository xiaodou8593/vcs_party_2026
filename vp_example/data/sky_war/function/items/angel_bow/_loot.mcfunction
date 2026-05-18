#sky_war:items/angel_bow/_loot
# 获得angel_bow掉落物实例
# 输入执行位置
# 输出entity @e[tag=result,limit=1]

function sky_war:items/angel_bow/_gain
tag @e[tag=result] remove result
summon item ~ ~ ~ {Tags:["result"],Item:{id:"minecraft:glass",count:1b}}
data modify entity @e[tag=result,limit=1] Item set from storage sky_war:io result