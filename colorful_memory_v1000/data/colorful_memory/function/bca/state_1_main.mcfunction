scoreboard players remove #timer CMgloCtir 1
execute store result bossbar colorful_memory:time value run scoreboard players get #timer CMgloCtir
execute if score #timer CMgloCtir matches ..0 at @e[tag=bca_colorful_memory_center_marker,limit=1] run function colorful_memory:bca/next_color
execute unless entity @a[tag=colorful_memory_alive] run function colorful_memory:bca/state_1_to_2