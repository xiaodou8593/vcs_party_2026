scoreboard players set @s gc.leave_game 0
execute store result score player_count gc if entity @a[tag=playing]
execute if score player_count gc matches 3.. run return run function gc:__tick__/nested_return_0
