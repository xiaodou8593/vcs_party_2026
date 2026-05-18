#dictator:start_game
# dictator:main调用

# 设置游戏开始

# 下一刻跳转到进行状态
data modify storage vp_core:io game_state set value "running"

function dictator:load

#tp到大厅
execute run tp @a[tag=vp_player] 1.5 -60 5.5

# 不满足开始条件则跳转到结束状态
function dictator:_start_check
execute if score res int matches 0 run data modify storage vp_core:io game_state set value "over"