function gc:game/reset_round
scoreboard players set state gc -1
data modify storage vp_core:io game_state set value "over"
tellraw @a {text: "\u6709\u73a9\u5bb6\u4e0b\u7ebf\uff0c\u6e38\u620f\u5f3a\u5236\u7ed3\u675f\uff01", color: "red"}
function gc:game/lobby
