#vp_hunger:event/supply_start
# vp_hunger:event/waiting调用

scoreboard players add event_cnt int 1

execute as @a at @s run playsound minecraft:block.note_block.pling player @s ~ ~ ~ 1.0 2.0

# 生成地图物资点
execute store result score inp int if entity @a[tag=vp_gamer]
scoreboard players add inp int 1
scoreboard players operation inp int /= 2 int
scoreboard players operation inp int > 5 int
scoreboard players operation inp int < 20 int
function vp_core:utils/_rand_points
execute as @e[tag=result] at @s run function vp_core:utils/_over_surface
tag @e[tag=result] add vp_hunger_event_points
tellraw @a ["",{"text":"[vp_hunger]: ","color":"gray","bold":true}, {"text":"物资补给","color":"light_purple","bold":true}, {"text":"已经生成，以下是坐标: ","color":"gray","italic":true}]
execute as @e[tag=result] run tellraw @a ["[",{"text":"supply_point","bold":true,"color":"light_purple"},"]: ",{"nbt":"Pos","entity":"@s","color":"gray","interpret":false}]
execute as @e[tag=result] at @s run function vp_hunger:event/supply_chest

data modify storage vp_hunger:io event_next set value "hunger"