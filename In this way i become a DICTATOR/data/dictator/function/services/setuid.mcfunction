scoreboard players set @a[tag=!givinguid] uid 0
tag @r[tag=!givinguid] add givinguid
execute as @a[tag=givinguid] if entity @s[scores={uid=1..}] run scoreboard players remove @s uid 1
execute as @a[tag=givinguid] unless entity @s[scores={uid=1..}] store result score @s uid run scoreboard players get $population_constant int
execute if entity @a[tag=givinguid] unless entity @a[scores={uid=1},tag=givinguid] run function dictator:services/setuid
execute if entity @a[tag=givinguid] if entity @a[scores={uid=1},tag=givinguid] run tag @a remove givinguid