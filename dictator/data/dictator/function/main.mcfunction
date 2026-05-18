#dictator:main
# vp_game主程序

data modify storage dictator:io temp_state set from storage vp_core:io game_state
# 选择状态分支
execute if data storage dictator:io {temp_state:"prepared"} run function dictator:start_game
execute if data storage dictator:io {temp_state:"running"} run function dictator:running
execute if data storage dictator:io {temp_state:"rewarding"} run function dictator:rewarding