execute at @e[tag=bca_colorful_memory_center_marker,limit=1] positioned ~-7 ~3 ~-7 run function colorful_memory:bca/generate_map
bossbar set colorful_memory:time name {"text":"记住颜色，不求多记但求牢记","color":"yellow","bold":true}
bossbar set colorful_memory:time color yellow
bossbar set colorful_memory:time max 400
scoreboard players set #timer CMgloCtir 400
tellraw @a {"text":"[有色记忆]现在开始20秒时间记住颜色","color":"yellow"}
execute at @a[tag=vp_player] run playsound minecraft:entity.player.levelup player @s ~ ~ ~ 2 2
scoreboard players set #state CMgloCtir 0