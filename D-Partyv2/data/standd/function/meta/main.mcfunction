#standd:meta/main
# vp_game主程序

data modify storage standd:io temp_state set from storage vp_core:io game_state
# 选择状态分支
execute if data storage standd:io {temp_state:"prepared"} run function standd:meta/start_game
execute if data storage standd:io {temp_state:"running"} run function standd:meta/running
execute if data storage standd:io {temp_state:"rewarding"} run function standd:meta/rewarding
execute if data storage standd:io {temp_state:"over"} run function standd:game/destory