scoreboard players operation scale.impact gc -= @s gc.money_thrown
scoreboard players operation scale_right gc += @s gc.money_thrown
scoreboard players operation #add gc = judge_patience_addition gc
scoreboard players operation #add gc *= @s gc.money_thrown
scoreboard players operation judge_patience gc += #add gc
execute at 00000000-0000-0000-0001-000000000001 if score @s gc.money_thrown matches 1.. run function gc:scale/push_right/nested_execute_0
scoreboard players set @s gc.money_thrown 0
