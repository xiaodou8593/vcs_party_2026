execute if score state_timer gc matches 1.. run return run function gc:__tick__/state_3/nested_return_0
execute if score countdown gc matches 1.. run scoreboard players remove countdown gc 1
execute if score judge_patience gc matches 1.. run scoreboard players remove judge_patience gc 1
execute as @a[tag=playing, limit=2] run function gc:__tick__/state_3/nested_execute_0
execute if score judge_patience gc >= max_judge_patience gc run function gc:__tick__/state_3/nested_execute_1
execute if score judge_patience gc matches 0 run function gc:__tick__/state_3/nested_execute_2
execute if score countdown gc matches 0 run scoreboard players set state gc 4
