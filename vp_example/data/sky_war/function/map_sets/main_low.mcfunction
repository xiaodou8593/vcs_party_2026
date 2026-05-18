#sky_war:map_sets/main_low
# sky_war:map_sets/main调用

data modify entity 0-0-0-0-0 Pos set from storage vp_core:io field_center
execute if data storage sky_war:io map_sets{red_beacon:1b} at 0-0-0-0-0 positioned ~118.5 ~321.5 ~51.5 run function sky_war:map_sets/red_beacon/main
execute if data storage sky_war:io map_sets{blue_beacon:1b} at 0-0-0-0-0 positioned ~-37.5 ~321.5 ~51.5 run function sky_war:map_sets/blue_beacon/main
tp 0-0-0-0-0 0 0 0

execute as @e[tag=sw_chest] at @s if entity @a[tag=vp_gamer,distance=..8] run function sky_war:map_sets/chest/main

execute as @e[tag=sw_missile_shooter] run function sky_war:map_sets/missile_shooter/main