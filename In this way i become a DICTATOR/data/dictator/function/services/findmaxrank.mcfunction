execute unless entity @a[tag=rankfinded] run scoreboard players set $maxrank int -2147483648
execute unless entity @a[tag=rankfinded] run tag @a[tag=punished] add rankfinded
execute if entity @a[tag=!rankfinded] run tag @r[tag=!punished,tag=!rankfinded] add rankfind
scoreboard players operation $maxrank int > @a[tag=rankfind] rank
tag @a[tag=rankfind] add rankfinded
tag @a remove rankfind
execute if entity @a[tag=!rankfinded] run function dictator:services/findmaxrank
execute if entity @a[tag=rankfinded] run tag @a remove rankfinded