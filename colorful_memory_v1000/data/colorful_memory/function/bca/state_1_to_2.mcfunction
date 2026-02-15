scoreboard players set #timer CMgloCtir 100
bossbar set colorful_memory:time value 0
bossbar set colorful_memory:time name {"text":"游戏结束","color":"white","bold":true}
tellraw @a {"text":"[有色记忆]游戏结束","color":"gold"}
execute at @a[tag=vp_player] run playsound minecraft:entity.player.levelup player @s ~ ~ ~ 2 2
scoreboard players set #state CMgloCtir 2