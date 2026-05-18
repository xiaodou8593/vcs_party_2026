tag @s add this
execute as @e[type=item] if items entity @s contents gold_ingot run function gc:game/clear_players_thrown_money/nested_execute_0
tag @s remove this
