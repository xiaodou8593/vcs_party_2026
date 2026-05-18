execute unless score state gc matches 3 run return run function gc:game/return_back_money
execute if score state_timer gc matches 1.. run return run function gc:game/return_back_money
scoreboard players operation @s gc.money -= @s gc.money_thrown.trigger
scoreboard players operation @s gc.money_thrown += @s gc.money_thrown.trigger
scoreboard players set @s gc.money_thrown.trigger 0
function gc:game/clear_players_thrown_money
