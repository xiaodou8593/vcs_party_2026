function gc:game/reset_round
scoreboard players operation state_timer gc = next_round_delay gc
scoreboard players set state gc 3
function gc:ani/show_bar
