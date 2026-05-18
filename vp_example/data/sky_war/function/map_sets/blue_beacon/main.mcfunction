#sky_war:map_sets/blue_beacon/main
# sky_war:map_sets/main_low调用

execute unless entity @a[tag=vp_gamer,scores={sw_team=0},distance=..60] run return fail
effect give @a[tag=vp_gamer,scores={sw_team=0},distance=..60] minecraft:glowing 1 1 true
playsound minecraft:block.note_block.harp player @a ~ ~ ~ 1.5 1.8