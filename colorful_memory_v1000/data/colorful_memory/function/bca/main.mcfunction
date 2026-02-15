# 准备阶段
execute if score #state CMgloCtir matches -1 run function colorful_memory:bca/state_ready_main

# 颜色展示阶段
execute if score #state CMgloCtir matches 0 run function colorful_memory:bca/state_0_main

# 主阶段
execute if score #state CMgloCtir matches 1 run function colorful_memory:bca/state_1_main

# 结算阶段
execute if score #state CMgloCtir matches 2 run function colorful_memory:bca/state_2_main

execute as @a[tag=vp_gamer] at @s run function colorful_memory:bca/player_main