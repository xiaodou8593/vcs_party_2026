execute store result score time gc store result score 20time gc store result score 5time gc run time query gametime
scoreboard players operation 20time gc %= #20 gc
scoreboard players operation 5time gc %= #5 gc
function gc:ani/__tick__
execute unless score state gc matches 0.. run function gc:starter/__tick__
execute as @e[tag=scale] at @s run function gc:scale/__etick__
execute as @e[type=item_display, tag=aj.judge.root, limit=1] at @s run function gc:judge/__etick__
execute as @a at @s run function gc:__tick__/nested_execute_2
execute if score state gc matches 0 run return run function gc:__tick__/state_0
execute if score state gc matches 1 run return run function gc:__tick__/state_1
execute if score state gc matches 2 run return run function gc:__tick__/state_2
execute if score state gc matches 3 run return run function gc:__tick__/state_3
execute if score state gc matches 4 run return run function gc:__tick__/state_4
execute if score state gc matches 5 run return run function gc:__tick__/state_5
execute if score state gc matches 6 run return run function gc:__tick__/state_6
execute if score state gc matches 10 run return run function gc:__tick__/state_10
execute if score state gc matches 11 run return run function gc:__tick__/state_11
execute if score state gc matches 12 run return run function gc:__tick__/state_12
