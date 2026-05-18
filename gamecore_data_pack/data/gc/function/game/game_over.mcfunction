execute if score final_win_flag gc matches 1 run function gc:game/reward_right
execute if score final_win_flag gc matches 2 run function gc:game/reward_left
execute if score final_win_flag gc matches 3 run function gc:game/game_over/nested_execute_0
function gc:game/reset_round
scoreboard players set state gc -1
tellraw @a {translate: "\u6e38\u620f\u7ed3\u675f\uff01", color: "green"}
function gc:game/lobby
