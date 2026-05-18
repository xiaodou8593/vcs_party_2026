#sky_war:map_sets/missile_shooter/set_operation
# sky_war:map_sets/missile_shooter/_new调用

execute align xyz positioned ~0.5 ~0.5 ~0.5 run tp @s ~ ~0.65 ~
execute at @s run setblock ~ ~-0.65 ~ minecraft:dispenser[facing=up,triggered=false]{Items:[],components:{}}
execute at @s run item replace block ~ ~-0.65 ~ container.0 with minecraft:firework_rocket 64

function sky_war:map_sets/missile_shooter/_update_text