tellraw @a {"text": "\u00a76检测到人数不足，游戏自动终止！"}
#function dictator:load
function dropitem:load

data modify storage vp_core:io game_state set value "over"
#function dictator:services/gameend