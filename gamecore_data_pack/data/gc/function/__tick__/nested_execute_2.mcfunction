execute if score 20time gc matches 13 run effect give @s saturation infinite 0 true
execute if score @s gc.leave_game matches 1.. run function gc:__tick__/nested_execute_0
execute if score @s gc.money_thrown.trigger matches 1.. run function gc:__tick__/nested_execute_1
