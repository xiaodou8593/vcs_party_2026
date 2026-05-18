#vp_hunger:event/hunger_player
# vp_hunger:event/hunger_start调用

attribute @s minecraft:waypoint_transmit_range base reset
execute at @s run playsound minecraft:entity.ender_dragon.ambient player @a ~ ~ ~ 50.0 1.0
data modify storage vp_hunger:io hunger_uuid set from entity @s UUID
tellraw @a ["",{"text":"[vp_hunger]: ","color":"gray","bold":true}, {"text":"所有人都想吃掉","color":"gray","italic":true}, {"selector":"@s","color":"aqua","italic":true}]
tellraw @a ["",{"text":"[vp_hunger]: ","color":"gray","bold":true}, {"selector":"@s","color":"aqua","italic":true}, {"text":"被击杀之前，其他人的","color":"gray","italic":true}, {"text":"饥饿效果","color":"dark_green","bold":true}, {"text":"不会消失","color":"gray","italic":true}]