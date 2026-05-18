scoreboard players operation money gc = @s gc.money_thrown.trigger
function gc:game/money_give_only
scoreboard players set @s gc.money_thrown.trigger 0
function gc:game/clear_players_thrown_money
