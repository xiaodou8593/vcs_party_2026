execute store result bossbar judge_patience_bar value run scoreboard players get judge_patience gc
execute if score state gc matches 3 if score countdown gc matches 1.. run function gc:ani/__tick__/nested_execute_0
