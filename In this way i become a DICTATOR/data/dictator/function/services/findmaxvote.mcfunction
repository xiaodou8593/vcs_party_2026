execute unless entity @a[tag=votefinded] run scoreboard players set $maxvote int -2147483648
execute unless entity @a[tag=votefinded] run tag @a[tag=punished] add votefinded
execute if entity @a[tag=!votefinded] run tag @r[tag=!punished,tag=!votefinded] add votefind
scoreboard players operation $maxvote int > @a[tag=votefind] vote
tag @a[tag=votefind] add votefinded
tag @a remove votefind
execute if entity @a[tag=!votefinded] run function dictator:services/findmaxvote
execute if entity @a[tag=votefinded] run tag @a remove votefinded