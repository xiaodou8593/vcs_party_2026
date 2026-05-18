execute store result score player_count gc if entity @a[tag=playing]
execute if score player_count gc matches 3.. run return 0
tag @s add playing
scoreboard players add player_count gc 1
execute if score player_count gc matches 2 run function gc:game/start
