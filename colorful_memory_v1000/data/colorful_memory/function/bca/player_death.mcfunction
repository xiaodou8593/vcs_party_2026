tag @s remove colorful_memory_alive
gamemode spectator @s
scoreboard players set #const_4 CMgloCtir 4
scoreboard players operation inp int = #reached_level CMgloCtir
scoreboard players operation inp int /= #const_4 CMgloCtir
tellraw @a [{"text":"[有色记忆]","color":"dark_green"},{"type":"selector","selector":"@s","color":"green"},{"text":"坚持了","color":"dark_green"},{"type":"score","score":{"objective":"CMgloCtir","name":"#reached_level"}},{"text":"个阶段，获得"},{"text":"绿宝石+","color":"green"},{"type":"score","score":{"objective":"int","name":"inp"}}]
function vp_core:emerald/_add
title @s clear
playsound minecraft:entity.pig.death player @s ~ ~ ~ 2 1