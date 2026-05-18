#sky_war:map_sets/red_cover/_del
# 删除红方警报信标

data modify entity @e[tag=math_marker,limit=1] Pos set from storage vp_core:io field_center
execute at @e[tag=math_marker,limit=1] positioned ~117.5 ~320.5 ~50.5 run \
	fill ~ ~ ~ ~2 ~ ~2 air
execute at @e[tag=math_marker,limit=1] positioned ~118.5 ~321.5 ~51.5 run \
	setblock ~ ~ ~ air
execute at @e[tag=math_marker,limit=1] positioned ~118.5 ~322.5 ~51.5 run \
	setblock ~ ~ ~ air
tp @e[tag=math_marker,limit=1] 0 0 0

data modify storage sky_war:io map_sets.red_beacon set value 0b