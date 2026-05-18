function dictator:services/findmaxrank
scoreboard players add $tmp int 1
execute unless score $tmp int > $maxrank int if score $tmp int matches 1 run tellraw @a [{"text":"票数第"},{"text":"1","color": "red"},{"text":"名:","color": "white"},{"selector":"@a[scores={rank=1},tag=!punished]","separator": "、","color": "red"}]
execute unless score $tmp int > $maxrank int if score $tmp int matches 2 run tellraw @a [{"text":"票数第"},{"text":"2","color": "gold"},{"text":"名:","color": "white"},{"selector":"@a[scores={rank=2},tag=!punished]","separator": "、","color": "gold"}]
execute unless score $tmp int > $maxrank int if score $tmp int matches 3 run tellraw @a [{"text":"票数第"},{"text":"3","color": "yellow"},{"text":"名:","color": "white"},{"selector":"@a[scores={rank=3},tag=!punished]","separator": "、","color": "yellow"}]
execute unless score $tmp int > $maxrank int unless score $tmp int matches 1..3 as @a if score @s rank = $tmp int run tag @s add selected
execute unless score $tmp int > $maxrank int unless score $tmp int matches 1..3 run tellraw @a [{"text":"票数第"},{"score":{"objective": "int","name": "$tmp"},"color": "green"},{"text":"名:","color": "white"},{"selector":"@a[tag=!punished,tag=selected]","separator": "、","color": "green"}]
execute if score $tmp int > $maxrank int as @a[tag=!punished] if score @s vote matches ..0 run tag @s add selected
execute if score $tmp int > $maxrank int as @a[tag=!punished,limit=1] if score @s vote matches ..0 run tellraw @a [{"text":"未上榜0票玩家:"},{"selector":"@a[tag=!punished,tag=selected]","separator": "、","color": "aqua"}]
tag @a[tag=selected] remove selected

#递归/结束

execute unless score $tmp int > $maxrank int run function dictator:services/aboutgameend/displayrank

execute if score $tmp int > $maxrank int run tag @a[scores={rank=1}] add 1st
execute if score $tmp int > $maxrank int run tag @a[scores={rank=2}] add 2nd
execute if score $tmp int > $maxrank int run tag @a[scores={rank=3}] add 3rd
execute if score $tmp int > $maxrank int run gamemode spectator @a[tag=!1st,tag=!2nd,tag=!3rd]
execute if score $tmp int > $maxrank int run tp @a[tag=!1st,tag=!2nd,tag=!3rd] -3.5 138.5 24.5 0 25
execute if score $tmp int > $maxrank int run function dictator:services/aboutgameend/calculate
execute if score $tmp int > $maxrank int run scoreboard players set $tmp int 0