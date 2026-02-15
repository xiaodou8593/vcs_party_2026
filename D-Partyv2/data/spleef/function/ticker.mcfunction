execute if score $start_in calc.dah matches 1.. run return run function spleef:init/cd/main

scoreboard players add #time calc.dah 1

execute as @a[tag=vp_gamer,tag=!dah.sple.died] run function spleef:death/check_death

execute store result score #player_left calc.dah if entity @a[tag=vp_gamer,tag=!dah.sple.died]

scoreboard players add #loop_20 calc.dah 1
execute if score #loop_20 calc.dah matches 20.. run scoreboard players set #loop_20 calc.dah 0

execute if score #loop_20 calc.dah matches 0 if score #time calc.dah matches 1200.. as @a[tag=vp_gamer,tag=!dah.sple.died] run function spleef:death/give_snowball

execute as @e[type=marker,tag=splf.sound,distance=..100] at @s run function spleef:death/sound
execute as @e[type=snowball,tag=!splf.proc,distance=..100] at @s run function spleef:death/snowball
execute as @e[type=marker,tag=splf.marker.snowball_rider,distance=..100] at @s run function spleef:death/check_snow_nearby
execute as @e[type=item] if items entity @s contents diamond_shovel[custom_data~{spleef_shovel:1}] run kill


execute if score #time calc.dah matches 600 run loot give @a[tag=vp_gamer] loot spleef:lanucher
execute if score #time calc.dah matches 600 run loot give @a[tag=vp_gamer] loot spleef:lanucher
execute if score #time calc.dah matches 900 run loot give @a[tag=vp_gamer] loot spleef:lanucher
execute if score #time calc.dah matches 900 run loot give @a[tag=vp_gamer] loot spleef:lanucher
execute if score #time calc.dah matches 1200 run loot give @a[tag=vp_gamer] loot spleef:lanucher
execute if score #time calc.dah matches 1200 run loot give @a[tag=vp_gamer] loot spleef:lanucher

return 1
scoreboard players set #player_left calc.dah 2
