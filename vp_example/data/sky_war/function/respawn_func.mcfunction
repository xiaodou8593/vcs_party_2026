#sky_war:respawn_func
# 复活动作

title @s reset
title @s title {"text":"你已死亡！","color":"dark_red"}

execute if entity @s[team=red] run scoreboard players add blue sw_score 1
execute if entity @s[team=blue] run scoreboard players add red sw_score 1

clear @s
gamemode spectator @s

data modify entity @e[tag=math_marker,limit=1] Pos set from storage vp_core:io field_center
execute at @e[tag=math_marker,limit=1] run tp @s ~ ~256 ~
tp @e[tag=math_marker,limit=1] 0 0 0

scoreboard players set @s sw_respawn_timer 10