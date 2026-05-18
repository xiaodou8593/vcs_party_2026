#sky_war:map_sets/red_cover/_gen
# 生成红方防空盖

data modify entity @e[tag=math_marker,limit=1] Pos set from storage vp_core:io field_center
execute at @e[tag=math_marker,limit=1] positioned ~131.5 ~324.5 ~37.5 run \
	fill ~ ~ ~ ~-26 ~ ~7 glass
execute at @e[tag=math_marker,limit=1] positioned ~129.5 ~324.5 ~45.5 run \
	fill ~ ~ ~ ~-24 ~ ~ glass
execute at @e[tag=math_marker,limit=1] positioned ~131.5 ~324.5 ~64.5 run \
	fill ~ ~ ~ ~-26 ~ ~-18 glass
execute at @e[tag=math_marker,limit=1] positioned ~131.5 ~324.5 ~46.5 run \
	fill ~ ~ ~ ~ ~ ~2 air
execute at @e[tag=math_marker,limit=1] positioned ~131.5 ~320.5 ~44.5 run \
	setblock ~ ~ ~ minecraft:birch_stairs[facing=south,half=bottom,shape=straight,waterlogged=false]
execute at @e[tag=math_marker,limit=1] positioned ~131.5 ~321.5 ~45.5 run \
	setblock ~ ~ ~ minecraft:birch_stairs[facing=south,half=bottom,shape=straight,waterlogged=false]
execute at @e[tag=math_marker,limit=1] positioned ~131.5 ~322.5 ~46.5 run \
	setblock ~ ~ ~ minecraft:birch_stairs[facing=south,half=bottom,shape=straight,waterlogged=false]
execute at @e[tag=math_marker,limit=1] positioned ~131.5 ~323.5 ~47.5 run \
	setblock ~ ~ ~ minecraft:birch_stairs[facing=south,half=bottom,shape=straight,waterlogged=false]
execute at @e[tag=math_marker,limit=1] positioned ~131.5 ~324.5 ~48.5 run \
	setblock ~ ~ ~ minecraft:birch_stairs[facing=south,half=bottom,shape=straight,waterlogged=false]
execute at @e[tag=math_marker,limit=1] positioned ~131.5 ~320.5 ~45.5 run \
	setblock ~ ~ ~ minecraft:birch_stairs[facing=north,half=top,shape=straight,waterlogged=false]
execute at @e[tag=math_marker,limit=1] positioned ~131.5 ~321.5 ~46.5 run \
	setblock ~ ~ ~ minecraft:birch_stairs[facing=north,half=top,shape=straight,waterlogged=false]
execute at @e[tag=math_marker,limit=1] positioned ~131.5 ~322.5 ~47.5 run \
	setblock ~ ~ ~ minecraft:birch_stairs[facing=north,half=top,shape=straight,waterlogged=false]
execute at @e[tag=math_marker,limit=1] positioned ~131.5 ~323.5 ~48.5 run \
	setblock ~ ~ ~ minecraft:birch_stairs[facing=north,half=top,shape=straight,waterlogged=false]
tp @e[tag=math_marker,limit=1] 0 0 0

data modify storage sky_war:io map_sets.red_cover set value 1b