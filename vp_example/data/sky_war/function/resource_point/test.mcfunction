#sky_war:resource_point/test

kill @e[tag=sw_resource_point]
data modify storage sky_war:io input set value {\
	resource_item:{id:"minecraft:iron_ingot",count:1b},\
	resource_base:"minecraft:iron_block",\
	resource_cd:2,\
	resource_timer:0,\
	max_count:50\
}
data modify entity @e[tag=math_marker,limit=1] Pos set from storage vp_core:io field_center
execute at @e[tag=math_marker,limit=1] positioned ~-51.0 ~320.0 ~55.5 \
	run function sky_war:resource_point/_new
execute at @e[tag=math_marker,limit=1] positioned ~-51.0 ~320.0 ~56.5 \
	run function sky_war:resource_point/_new

data modify storage sky_war:io input set value {\
	resource_item:{id:"minecraft:gold_ingot",count:1b},\
	resource_base:"minecraft:gold_block",\
	resource_cd:10,\
	resource_timer:0,\
	max_count:16\
}
execute at @e[tag=math_marker,limit=1] positioned ~-49.0 ~320.0 ~56.5 \
	run function sky_war:resource_point/_new

data modify storage sky_war:io input set value {\
	resource_item:{id:"minecraft:emerald",count:1b},\
	resource_base:"minecraft:emerald_block",\
	resource_cd:90,\
	resource_timer:0,\
	max_count:3\
}
execute at @e[tag=math_marker,limit=1] positioned ~-47.0 ~320.0 ~56.5 \
	run function sky_war:resource_point/_new

tp @e[tag=math_marker,limit=1] 0 0 0