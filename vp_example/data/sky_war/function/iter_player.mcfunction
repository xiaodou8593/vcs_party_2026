#sky_war:iter_player
# 迭代玩家模型
# 标签#vp_core:iter_player

execute if score vp_use_sb int matches 1.. if data storage vp_core:io {game_prefix:"sky_war:",control_state:"running"} at @s anchored eyes positioned ^ ^ ^ run function sky_war:shoot_sb
execute if score vp_drop_item int matches 1.. if data storage vp_core:io {game_prefix:"sky_war:",control_state:"running"} at @s anchored eyes positioned ^ ^ ^ as @e[type=item,distance=..5.0] if items entity @s container.0 minecraft:end_crystal run function sky_war:end_crystal