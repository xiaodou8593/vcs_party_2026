#vp_hunger:respawn_func
# 复活动作

title @s reset
title @s title {"text":"你已死亡！","color":"dark_red"}

execute unless data storage vp_core:io {game_state:"running"} run return run gamemode spectator @s
function vp_core:player_types/watcher/_be
gamemode spectator @s
tp @s @a[tag=vp_gamer,limit=1,sort=random]