execute store result storage gc:io money int 1 run scoreboard players get money gc
execute if score money gc matches 1.. run function gc:game/money_give_only/money_add with storage gc:io
