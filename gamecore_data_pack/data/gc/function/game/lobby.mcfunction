gamemode adventure @a
function gc:ani/hide_bar
function gc:game/reset_round
data modify storage vp_core:io game_state set value "over"
tag @a remove playing
