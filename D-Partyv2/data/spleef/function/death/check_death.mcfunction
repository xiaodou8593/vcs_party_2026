effect give @s instant_health 40 1 true
effect give @s resistance 2 10 true
effect give @s saturation 2 2 true


execute store result score #shovel calc.dah run clear @s diamond_shovel[custom_data~{spleef_shovel:1}] 0
execute unless score #shovel calc.dah matches 1 run function spleef:death/return_shovel
execute if score @s launch_tick matches 1.. run function spleef:items/launch_tick

execute if score @s spef.snow_mined matches 1.. run give @s snowball[max_stack_size=99] 3
execute if score @s spef.snow_mined matches 1.. run scoreboard players remove @s spef.snow_mined 1

execute store result score #this_y calc.dah run data get entity @s Pos[1]






execute if score #this_y calc.dah >= #min_y calc.dah run return fail

gamemode spectator @s
tag @s add dah.sple.died

execute at @s run playsound entity.enderman.death master @s ~ ~ ~ 1 1 1
tellraw @s {text:"你失败了！",color:"red"}