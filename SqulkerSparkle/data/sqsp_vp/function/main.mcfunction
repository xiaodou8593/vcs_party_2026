#sqsp_vp:main
# vp_game主程序

function sqsp:main

data modify storage sqsp_vp:io temp_state set from storage vp_core:io game_state
# 选择状态分支
execute if data storage sqsp_vp:io {temp_state:"prepared"} run function sqsp_vp:start_game
execute if data storage sqsp_vp:io {temp_state:"running"} run function sqsp_vp:running
execute if data storage sqsp_vp:io {temp_state:"rewarding"} run function sqsp_vp:rewarding