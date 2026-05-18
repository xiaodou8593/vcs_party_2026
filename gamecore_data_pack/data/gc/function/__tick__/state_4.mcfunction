tellraw @a {text: "[\u6cd5\u5b98] \u4f11\u5ead\uff01", color: "gold"}
function gc:ani/hide_bar
scoreboard players set loser gc -1
execute if score scale_right gc > scale_left gc run scoreboard players set loser gc 0
execute if score scale_left gc > scale_right gc run scoreboard players set loser gc 1
execute if score loser gc matches -1 run return run function gc:__tick__/state_4/nested_return_0
function gc:game/winner_robbery
scoreboard players operation state_timer gc = comfort_delay gc
scoreboard players set state gc 5
