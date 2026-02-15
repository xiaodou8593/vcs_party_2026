#vp_hunger:event/supply
# vp_hunger:event/main调用

execute if score event_timer int matches 1.. run return fail
# 物资时间结束，状态跳转
execute at @e[tag=vp_hunger_event_points] run setblock ~ ~ ~ air
kill @e[tag=vp_hunger_event_points]
execute as @a at @s run playsound minecraft:block.note_block.pling player @s ~ ~ ~ 1.0 1.0
tellraw @a ["",{"text":"[vp_hunger]: ","color":"gray","bold":true}, {"text":"物资补给时间已结束，物资箱子已被清空","color":"gray","italic":true}]
data modify storage vp_hunger:io event_state set value "waiting"
scoreboard players set event_cd int 120
scoreboard players operation event_timer int = event_cd int