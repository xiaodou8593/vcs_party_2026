#sky_war:start_game
# sky_war:main调用

# 访问基准点位置
data modify entity @e[tag=math_marker,limit=1] Pos set from storage vp_core:io field_center

# 设置物品
scoreboard objectives add sw_pro dummy
execute as @a[tag=vp_gamer] store result score @s sw_pro run random value 0..4
execute as @a[tag=vp_gamer] run function sky_war:_set_items

# 初始化地图设施
function sky_war:map_sets/init

# 生成商店
# 红队商店
data modify storage vp_core:io input set value {\
	open_gui:"sky_war:guis/shop",\
	custom_name:{"text":"云端商店","bold":true,"color":"light_purple"}\
}
execute at @e[tag=math_marker,limit=1] positioned ~109.0 ~320.0 ~39.5 run function vp_core:utils/ender_gui/_new
tag @e[tag=result,limit=1] add vp_instance
execute at @e[tag=math_marker,limit=1] positioned ~109.0 ~320.0 ~42.5 as @e[tag=result,limit=1] run function vp_core:utils/ender_gui/_facing_here
# 蓝队商店
data modify storage vp_core:io input set value {\
	open_gui:"sky_war:guis/shop",\
	custom_name:{"text":"云端商店","bold":true,"color":"light_purple"}\
}
execute at @e[tag=math_marker,limit=1] positioned ~-30.0 ~320.0 ~42.5 run function vp_core:utils/ender_gui/_new
tag @e[tag=result,limit=1] add vp_instance
execute at @e[tag=math_marker,limit=1] positioned ~-30.0 ~320.0 ~45.5 as @e[tag=result,limit=1] run function vp_core:utils/ender_gui/_facing_here

# 生成资源点
# 铁锭点
data modify storage sky_war:io input set value {\
	resource_item:{id:"minecraft:iron_ingot",count:1b},\
	resource_base:"minecraft:iron_block",\
	resource_cd:2,\
	resource_timer:0,\
	max_count:50\
}
execute at @e[tag=math_marker,limit=1] positioned ~129.0 ~320.0 ~51.5 \
	run function sky_war:resource_point/_new
execute at @e[tag=math_marker,limit=1] positioned ~129.0 ~320.0 ~52.5 \
	run function sky_war:resource_point/_new
execute at @e[tag=math_marker,limit=1] positioned ~-51.0 ~320.0 ~55.5 \
	run function sky_war:resource_point/_new
execute at @e[tag=math_marker,limit=1] positioned ~-51.0 ~320.0 ~56.5 \
	run function sky_war:resource_point/_new
execute at @e[tag=math_marker,limit=1] positioned ~52.0 ~301.0 ~45.5 \
	run function sky_war:resource_point/_new
# 金锭点
data modify storage sky_war:io input set value {\
	resource_item:{id:"minecraft:gold_ingot",count:1b},\
	resource_base:"minecraft:gold_block",\
	resource_cd:30,\
	resource_timer:0,\
	max_count:16\
}
execute at @e[tag=math_marker,limit=1] positioned ~-20.0 ~61.0 ~29.5 \
	run function sky_war:resource_point/_new
execute at @e[tag=math_marker,limit=1] positioned ~-19.0 ~61.0 ~29.5 \
	run function sky_war:resource_point/_new
execute at @e[tag=math_marker,limit=1] positioned ~52.0 ~4.0 ~15.5 \
	run function sky_war:resource_point/_new
execute at @e[tag=math_marker,limit=1] positioned ~71.0 ~4.0 ~91.5 \
	run function sky_war:resource_point/_new

# 绿宝石点
data modify storage sky_war:io input set value {\
	resource_item:{id:"minecraft:emerald",count:1b},\
	resource_base:"minecraft:emerald_block",\
	resource_cd:180,\
	resource_timer:0,\
	max_count:3\
}
execute at @e[tag=math_marker,limit=1] positioned ~27.0 ~2.0 ~-88.5 \
	run function sky_war:resource_point/_new

# 设置游戏开始
team add red
team modify red color red
team modify red friendlyFire false
execute at @e[tag=math_marker,limit=1] positioned ~116.0 ~320.0 ~49.5 \
	run team join red @a[distance=..30]

team add blue
team modify blue color blue
team modify blue friendlyFire false
execute at @e[tag=math_marker,limit=1] positioned ~-38.0 ~320.0 ~50.5 \
	run team join blue @a[distance=..30]

scoreboard objectives add sw_score dummy
scoreboard objectives setdisplay sidebar sw_score
team join red red
team join blue blue
scoreboard players set red sw_score 0
scoreboard players set blue sw_score 0

execute at @e[tag=math_marker,limit=1] run worldborder center ~ ~

tp @e[tag=math_marker,limit=1] 0 0 0

time set 18500
gamerule doDaylightCycle false
gamerule keepInventory true
gamerule doFireTick false
gamerule locatorBar true

scoreboard objectives add sw_respawn_timer dummy
scoreboard objectives add sw_fw_timer dummy
scoreboard objectives add sw_sb_timer dummy
scoreboard objectives add sw_team dummy

scoreboard players set @a[tag=vp_gamer,team=red] sw_team 0
scoreboard players set @a[tag=vp_gamer,team=blue] sw_team 1

execute as @a[tag=vp_player] at @s run playsound minecraft:entity.wither.spawn player @s ~ ~ ~ 1 1.0
title @a[tag=vp_gamer] reset
title @a[tag=vp_gamer] title {"text":"sky_war 游戏开始！","color":"dark_purple"}

bossbar add sw_timer ""
bossbar set minecraft:sw_timer style notched_10
bossbar set minecraft:sw_timer players @a
bossbar set minecraft:sw_timer color blue
execute store result bossbar minecraft:sw_timer value store result bossbar minecraft:sw_timer max run scoreboard players set sw_timer int 1800
bossbar set minecraft:sw_timer name ["",{"text":"[sky_war] ","color":"dark_purple","bold":true},{"text":"距离结束还剩: ", "color":"gray"},{"score":{"name":"0","objective":"int","color":"gray"}},{"text":"分"},{"score":{"name":"0","objective":"int","color":"gray"}},{"text":"秒"}]

# 下一刻跳转到进行状态
data modify storage vp_core:io game_state set value "running"

# 不满足开始条件则跳转到结束状态
function sky_war:_start_check
execute if score res int matches 0 run data modify storage vp_core:io game_state set value "over"