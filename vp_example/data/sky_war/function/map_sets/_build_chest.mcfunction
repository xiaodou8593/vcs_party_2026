#sky_war:map_sets/_build_chest
# 建造储物箱
# 传入玩家为执行者

data modify storage sky_war:io input set value {sw_team:0,locked:0}
execute store result storage sky_war:io input.sw_team int 1 run scoreboard players get @s sw_team

data modify entity @e[tag=math_marker,limit=1] Pos set from storage vp_core:io field_center
execute if score @s sw_team matches 0 at @e[tag=math_marker,limit=1] \
	positioned ~110.5 ~320.5 ~39.5 rotated 0.0 0.0 run \
	function sky_war:map_sets/chest/_new
execute if score @s sw_team matches 1 at @e[tag=math_marker,limit=1] \
	positioned ~-30.5 ~320.5 ~42.5 rotated 0.0 0.0 run \
	function sky_war:map_sets/chest/_new
tp @e[tag=math_marker,limit=1] 0 0 0
tag @e[tag=result,limit=1] add vp_instance

execute if score @s sw_team matches 0 run data modify storage sky_war:io map_sets.red_chest set value 1b
execute if score @s sw_team matches 1 run data modify storage sky_war:io map_sets.blue_chest set value 1b

teammsg 建造了储物箱