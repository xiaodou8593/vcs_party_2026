#dictator:rewarding
# dictator:main调用

# 奖励计时结束
execute unless entity @e[tag=vp_rewarding,limit=1] run return run data modify storage vp_core:io game_state set value "over"
# 获取奖励计时
scoreboard players operation temp_duration int = @e[tag=vp_rewarding,limit=1] killtime

# 奖励结算
execute if score temp_duration int matches 280 as @a[scores={score=20..}] run function dictator:gain_emerald
