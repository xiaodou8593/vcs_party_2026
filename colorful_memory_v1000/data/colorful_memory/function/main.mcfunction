#colorful_memory:main
# vp_game主程序

data modify storage colorful_memory:io temp_state set from storage vp_core:io game_state
# 选择状态分支
execute if data storage colorful_memory:io {temp_state:"prepared"} run function colorful_memory:start_game
execute if data storage colorful_memory:io {temp_state:"running"} run function colorful_memory:running
execute if data storage colorful_memory:io {temp_state:"rewarding"} run function colorful_memory:rewarding