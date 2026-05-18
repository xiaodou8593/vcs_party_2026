#sky_war:map_sets/blue_cover/_gen
# 生成蓝方防空盖

data modify entity @e[tag=math_marker,limit=1] Pos set from storage vp_core:io field_center
execute at @e[tag=math_marker,limit=1] positioned ~-25.5 ~324.5 ~37.5 run \
	fill ~ ~ ~ ~-26 ~ ~27 glass
execute at @e[tag=math_marker,limit=1] positioned ~-48.5 ~324.5 ~49.5 run \
	fill ~ ~ ~ ~ ~ ~3 air
execute at @e[tag=math_marker,limit=1] positioned ~-48.5 ~320.5 ~53.5 run \
	setblock ~ ~ ~ minecraft:birch_stairs[facing=north,half=bottom,shape=straight,waterlogged=false]
execute at @e[tag=math_marker,limit=1] positioned ~-48.5 ~321.5 ~52.5 run \
	setblock ~ ~ ~ minecraft:birch_stairs[facing=north,half=bottom,shape=straight,waterlogged=false]
execute at @e[tag=math_marker,limit=1] positioned ~-48.5 ~322.5 ~51.5 run \
	setblock ~ ~ ~ minecraft:birch_stairs[facing=north,half=bottom,shape=straight,waterlogged=false]
execute at @e[tag=math_marker,limit=1] positioned ~-48.5 ~323.5 ~50.5 run \
	setblock ~ ~ ~ minecraft:birch_stairs[facing=north,half=bottom,shape=straight,waterlogged=false]
execute at @e[tag=math_marker,limit=1] positioned ~-48.5 ~324.5 ~49.5 run \
	setblock ~ ~ ~ minecraft:birch_stairs[facing=north,half=bottom,shape=straight,waterlogged=false]
execute at @e[tag=math_marker,limit=1] positioned ~-48.5 ~320.5 ~52.5 run \
	setblock ~ ~ ~ minecraft:birch_stairs[facing=south,half=top,shape=straight,waterlogged=false]
execute at @e[tag=math_marker,limit=1] positioned ~-48.5 ~321.5 ~51.5 run \
	setblock ~ ~ ~ minecraft:birch_stairs[facing=south,half=top,shape=straight,waterlogged=false]
execute at @e[tag=math_marker,limit=1] positioned ~-48.5 ~322.5 ~50.5 run \
	setblock ~ ~ ~ minecraft:birch_stairs[facing=south,half=top,shape=straight,waterlogged=false]
execute at @e[tag=math_marker,limit=1] positioned ~-48.5 ~323.5 ~49.5 run \
	setblock ~ ~ ~ minecraft:birch_stairs[facing=south,half=top,shape=straight,waterlogged=false]
tp @e[tag=math_marker,limit=1] 0 0 0

data modify storage sky_war:io map_sets.blue_cover set value 1b