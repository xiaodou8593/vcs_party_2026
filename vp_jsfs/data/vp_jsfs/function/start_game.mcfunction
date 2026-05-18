#vp_jsfs:start_game
# vp_jsfs:main调用

# 设置游戏开始
scoreboard players set state gc -1
tag @a remove playing
tp @a 33 -15 58

# 下一刻跳转到进行状态
data modify storage vp_core:io game_state set value "running"

# 不满足开始条件则跳转到结束状态
function vp_jsfs:_start_check
execute if score res int matches 0 run data modify storage vp_core:io game_state set value "over"