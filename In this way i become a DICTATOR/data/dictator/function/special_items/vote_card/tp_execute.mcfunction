data modify storage dictator:io macro_args set value {}
execute store result storage dictator:io macro_args.a int 1 run scoreboard players get @s tp_trigger
function dictator:special_items/vote_card/tp_marco with storage dictator:io macro_args