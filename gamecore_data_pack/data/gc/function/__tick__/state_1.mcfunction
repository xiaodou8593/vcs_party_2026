execute store result score player_count gc if entity @a[tag=playing]
execute if score player_count gc matches ..1 run return run function gc:game/game_over_player_leave
execute if score player_count gc matches 3.. run function gc:game/fix_player_not_enough_or_too_many
execute if score round gc matches 1..8 run function gc:__tick__/state_1/get_final_win_flag
execute if score round gc matches 1..8 run execute if score final_win_flag gc matches 1..3 run return run function gc:game/game_over
function gc:__tick__/state_1/modify_money
execute if score round gc matches 9.. run function gc:__tick__/state_1/get_final_win_flag
execute if score round gc matches 9.. run execute if score final_win_flag gc matches 1..3 run return run function gc:game/game_over
execute if score round gc matches 8 run tellraw @a {text: "[\u6cd5\u5b98] \u4e4b\u540e\u4f60\u4eec\u7ed9\u6211\u60a0\u7740\u70b9\uff01\u4e0d\u518d\u53d1\u653e\u91d1\u952d\uff0c\u6bcf\u4eba\u6bcf\u56de\u5408\u6263\u96642\u91d1\u952d\uff01", color: "red"}
scoreboard players add round gc 1
scoreboard players set state gc 2
