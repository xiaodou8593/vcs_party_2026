#sky_war:map_sets/blue_cover/_del
# 删除蓝方警报信标

data modify entity @e[tag=math_marker,limit=1] Pos set from storage vp_core:io field_center
execute at @e[tag=math_marker,limit=1] positioned ~-38.5 ~320.5 ~50.5 run \
	fill ~ ~ ~ ~2 ~ ~2 air
execute at @e[tag=math_marker,limit=1] positioned ~-37.5 ~321.5 ~51.5 run \
	setblock ~ ~ ~ air
execute at @e[tag=math_marker,limit=1] positioned ~-37.5 ~322.5 ~51.5 run \
	setblock ~ ~ ~ air
tp @e[tag=math_marker,limit=1] 0 0 0

data modify storage sky_war:io map_sets.blue_beacon set value 0b