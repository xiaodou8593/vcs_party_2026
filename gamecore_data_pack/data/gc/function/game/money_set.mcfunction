clear @s gold_ingot
execute store result storage gc:io money int 1 run scoreboard players operation @s gc.money = money gc
function gc:game/money_set/money_set with storage gc:io
