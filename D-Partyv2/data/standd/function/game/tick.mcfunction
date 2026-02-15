


execute store result score #player_left calc.dah if entity @a[tag=vp_gamer,tag=!d.artist.died]

execute as @a[tag=vp_gamer] at @s run function standd:game/player/self

execute as @e[type=item] if items entity @s contents #standd:valid[custom_data~{d_artist:1}] run kill

execute if score $round_time calc.dah matches 1.. run function standd:game/target/round/cd
execute if score $round_time calc.dah matches ..-1 run function standd:game/target/round/wait