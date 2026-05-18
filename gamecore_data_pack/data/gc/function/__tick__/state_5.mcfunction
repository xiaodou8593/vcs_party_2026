execute if score state_timer gc matches 1.. run return run scoreboard players remove state_timer gc 1
function gc:game/return_back_to_loser
scoreboard players operation state_timer gc = modify_money_delay gc
scoreboard players set state gc 6
