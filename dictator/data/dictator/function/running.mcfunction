#dictator:running
# dictator:main调用

# 游戏主要逻辑

# 获取玩家人数
execute store result score temp_cnt int if entity @a[tag=vp_gamer]

# 玩家人数不足则游戏直接结束
execute if score temp_cnt int matches 0 run data modify storage vp_core:io game_state set value "over"

# 游戏仅剩一名玩家胜利（逻辑可改写）
execute unless score temp_cnt int matches 1 run return fail
data modify storage vp_core:io game_state set value "over"
