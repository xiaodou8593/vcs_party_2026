#sky_war:resource_point/summon_item
# sky_war:resource_point/main调用

# 计算数量
scoreboard players set res int 0
execute as @e[type=item,distance=..0.5] run function sky_war:resource_point/add_cnt
execute if score res int >= max_count int run return fail

tag @e[tag=result] remove result
summon item ~ ~0.2 ~ {Tags:["result","sw_resource"],Item:{id:"minecraft:glass",count:1b},Motion:[0.0d,0.15d,0.0d]}
data modify entity @e[tag=result,limit=1] Item set from storage sky_war:io resource_item

scoreboard players operation resource_timer int = resource_cd int