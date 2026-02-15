#standd:meta/running
# standd:meta/main调用

# 游戏主要逻辑

execute at @e[type=marker,limit=1,tag=d.artist.ROOT] run function standd:game/tick

# 获取玩家人数
execute store result score temp_cnt int if entity @a[tag=vp_gamer]

# 玩家人数不足则游戏直接结束
execute if score temp_cnt int matches 0 run data modify storage vp_core:io game_state set value "over"

# 游戏仅剩一名玩家胜利（逻辑可改写）
execute if score TOTAL_PLAYER calc.dah matches 1 if score #player_left calc.dah matches 1.. run return fail
execute if score TOTAL_PLAYER calc.dah matches 2.. if score #player_left calc.dah matches 2.. run return fail

tellraw @a ["",{"text":"Winner: ","color":"gold","bold":true},{"selector":"@a[tag=vp_gamer,limit=1,tag=!d.artist.died]","color":"gray"}]
data modify storage vp_core:io game_state set value "rewarding"
# 奖励计时器
summon marker 0 0 0 {Tags:["vp_rewarding"],CustomName:"vp_rewarding"}
scoreboard players set @e[tag=vp_rewarding,limit=1] killtime 300

