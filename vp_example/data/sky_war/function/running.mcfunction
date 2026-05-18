#sky_war:running
# sky_war:main调用

# 游戏主要逻辑


# 获取玩家人数
execute store result score temp_cnt int if entity @a[tag=vp_gamer]

# 玩家人数不足则游戏直接结束
execute if score temp_cnt int matches ..0 run data modify storage vp_core:io game_state set value "over"

# 游戏结束时玩家胜利（逻辑可改写）
scoreboard players operation temp_mod int = vp_clock int
scoreboard players operation temp_mod int %= 10 int
execute if score temp_mod int matches 0 run function sky_war:game_timer
execute if score sw_timer int matches 1.. run return fail

# 判定队伍胜利，获取胜利玩家
execute if score red sw_score > blue sw_score run function sky_war:red_win
execute if score red sw_score < blue sw_score run function sky_war:blue_win
execute if score red sw_score = blue sw_score run function sky_war:draw
data modify storage vp_core:io game_state set value "rewarding"
# 奖励计时器
summon marker 0 0 0 {Tags:["vp_rewarding"],CustomName:"vp_rewarding"}
scoreboard players set @e[tag=vp_rewarding,limit=1] killtime 300