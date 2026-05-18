#vp_hunger:event/hunger
# vp_hunger:event/main调用

# 获取饥饿玩家
data modify entity 0-0-0-0-1 Thrower set from storage vp_hunger:io hunger_uuid
execute as 0-0-0-0-1 on origin run tag @s[tag=vp_gamer] add tmp
execute store result score res int if entity @a[tag=tmp,limit=1]

# 状态效果
effect give @a[tag=tmp,limit=1] minecraft:glowing 1 1 true
execute if score event_cnt int matches 2 run effect give @a[tag=!tmp] minecraft:hunger 1 13 true
execute if score event_cnt int matches 4 run effect give @a[tag=!tmp] minecraft:hunger 1 17 true
execute if score event_cnt int matches 6 run effect give @a[tag=!tmp] minecraft:hunger 1 21 true
execute if score event_cnt int matches 8 run effect give @a[tag=!tmp] minecraft:hunger 1 25 true
execute if score event_cnt int matches 10.. run effect give @a[tag=!tmp] minecraft:hunger 1 29 true
tag @a[tag=tmp] remove tmp

# 刷新计时
scoreboard players operation event_timer int = event_cd int

execute if score res int matches 1 run return fail
# 事件结束，状态跳转
execute as @a at @s run playsound minecraft:block.note_block.pling player @s ~ ~ ~ 1.0 1.0
tellraw @a ["",{"text":"[vp_hunger]: ","color":"gray","bold":true}, {"text":"饥饿事件已结束","color":"gray","italic":true}]
data modify storage vp_hunger:io event_state set value "waiting"
scoreboard players set event_cd int 120
scoreboard players operation event_timer int = event_cd int