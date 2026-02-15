execute store result bossbar colorful_memory:time value run scoreboard players get #timer CMgloCtir
scoreboard players remove #timer CMgloCtir 1
execute if score #timer CMgloCtir matches ..0 run function colorful_memory:bca/state_ready_to_0