#spleef.dah:main
# vp_game主程序

data modify storage spleef.dah:io temp_state set from storage vp_core:io game_state
# 选择状态分支
execute if data storage spleef.dah:io {temp_state:"prepared"} run function spleef.dah:start_game
execute if data storage spleef.dah:io {temp_state:"running"} run function spleef.dah:running
execute if data storage spleef.dah:io {temp_state:"rewarding"} run function spleef.dah:rewarding
execute if data storage spleef.dah:io {temp_state:"over"} run function spleef:destory