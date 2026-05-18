#sky_war:items/sky_sword/main
# sky_sword主程序

execute if data entity @s {FallFlying:0b} run return fail
data modify entity 0-0-0-0-0 Pos set from entity @s Motion
execute as 0-0-0-0-0 positioned 0.0 0.0 0.0 if entity @s[distance=..0.5] run return fail

title @s times 0 2 0
title @s title ""
title @s subtitle {"text":"wind blowing","color":"aqua","bold":true}

scoreboard players operation temp_mod int = vp_clock int
scoreboard players operation temp_mod int %= 2 int
execute if score temp_mod int matches 0 at @s run playsound minecraft:entity.player.attack.sweep ambient @a ~ ~ ~ 0.3 0.8
execute at @s run particle minecraft:sweep_attack ~ ~ ~ 0.0 0.0 0.0 0.5 1 force @a
tag @s add tmp
execute at @s[scores={sw_team=0}] as @e[distance=..3.9,scores={sw_team=1}] run damage @s 8 minecraft:player_attack by @a[tag=tmp,limit=1]
execute at @s[scores={sw_team=1}] as @e[distance=..3.9,scores={sw_team=0}] run damage @s 8 minecraft:player_attack by @a[tag=tmp,limit=1]
tag @s remove tmp