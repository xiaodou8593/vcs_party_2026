#dictator:respawn_func
# 复活动作

execute if score $gamestart boolean matches 0 run tp @a 1.5 -60 5.5
execute unless score $gamestart boolean matches 0 run tp @a -0.5 135 -9.5