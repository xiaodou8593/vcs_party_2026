scoreboard players set $round_time calc.dah -1
execute as @a at @s run playsound block.anvil.land master @s ~ ~ ~ 1 0.8 1
function standd:game/plate/destory
scoreboard players add THIS_ROUND calc.dah 1
title @a actionbar "😱😱😱"