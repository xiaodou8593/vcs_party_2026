execute store result score player_count gc if entity @a[tag=playing]
execute if score player_count gc matches 2 run return 0
execute if score player_count gc matches ..1 run return run function gc:game/fix_player_not_enough_or_too_many/nested_return_0
execute if score player_count gc matches 3.. run function gc:game/fix_player_not_enough_or_too_many/nested_execute_0
