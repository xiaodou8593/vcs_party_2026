execute as @p[tag=!finded] run tag @s add finding

data modify block 1832225 -64 0 front_text.messages[0] set value {"selector":"@p[tag=finding]"}
scoreboard players add $tpid_holder tp_trigger 1
scoreboard players operation @p[tag=finding] tp_trigger = $tpid_holder tp_trigger
data modify storage dictator:io macro_args.a set from block 1832225 -64 0 front_text.messages[0]
execute store result storage dictator:io macro_args.b int 1 run scoreboard players get $tpid_holder tp_trigger

function dictator:special_items/vote_card/tellraw_who with storage dictator:io macro_args


execute as @p[tag=finding] run tag @s add finded
execute as @p[tag=finding] run tag @s remove finding

execute if entity @a[tag=!finded] run function dictator:special_items/vote_card/find_people_loop
execute unless entity @a[tag=!finded] run scoreboard players set $tpid_holder tp_trigger 0
execute unless entity @a[tag=!finded] run tag @a remove finded