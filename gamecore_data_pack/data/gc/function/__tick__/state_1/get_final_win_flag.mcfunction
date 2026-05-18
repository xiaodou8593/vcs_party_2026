scoreboard players set final_win_flag gc 0
execute as @a[tag=playing, limit=2] run function gc:__tick__/state_1/get_final_win_flag/nested_execute_0
