#sky_war:map_sets/missile_shooter/fill_cnt
# sky_war:map_sets/missile_shooter/main调用

scoreboard players operation @s timer = @s CD

#scoreboard players operation res int < @s max_cnt
#scoreboard players operation @s cnt = res int
scoreboard players operation @s cnt = @s max_cnt
playsound minecraft:block.lever.click player @a ~ ~ ~ 1.0 1.5

return fail

execute unless score @s cnt matches 1.. run return fail

data modify storage sky_war:io items set value []
data modify storage sky_war:io items append from block ~ ~-0.65 ~ Items[{id:"minecraft:firework_rocket"}]
execute if score res int matches 1.. run function sky_war:map_sets/missile_shooter/cost
data remove storage sky_war:io items[{count:0}]
data remove block ~ ~-0.65 ~ Items[{id:"minecraft:firework_rocket"}]
data modify block ~ ~-0.65 ~ Items append from storage sky_war:io items[]

playsound minecraft:block.lever.click player @a ~ ~ ~ 1.0 1.5

function sky_war:map_sets/missile_shooter/_update_text