execute store result storage gc:io money int 1 run scoreboard players get money gc
scoreboard players operation @s gc.money -= money gc
execute if score money gc matches 1.. run function gc:game/money_remove/money_remove with storage gc:io
