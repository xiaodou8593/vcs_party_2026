scoreboard players remove $start_in calc.dah 1
execute if score $start_in calc.dah matches 60 run return run function spleef:init/cd/3
execute if score $start_in calc.dah matches 40 run return run function spleef:init/cd/2
execute if score $start_in calc.dah matches 20 run return run function spleef:init/cd/1
execute if score $start_in calc.dah matches 1 run return run function spleef:init/cd/go

execute unless score $start_in calc.dah matches 20 run return fail
give @a[tag=vp_gamer] diamond_shovel[unbreakable={},custom_data={spleef_shovel:1}] 1
loot give @a[tag=vp_gamer] loot spleef:lanucher
loot give @a[tag=vp_gamer] loot spleef:lanucher
loot give @a[tag=vp_gamer] loot spleef:lanucher
loot give @a[tag=vp_gamer] loot spleef:lanucher
loot give @a[tag=vp_gamer] loot spleef:lanucher