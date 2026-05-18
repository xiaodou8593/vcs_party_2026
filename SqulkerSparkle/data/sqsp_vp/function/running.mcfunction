#sqsp_vp:running
# sqsp_vp:main调用

# 游戏主要逻辑

# 获取玩家人数
execute store result score temp_cnt int if entity @a[tag=vp_gamer]

# 玩家人数不足则游戏直接结束
execute if score temp_cnt int matches 0 run data modify storage vp_core:io game_state set value "over"

scoreboard players set target_score int 6000
scoreboard players set res int -1
execute if score white sqsp.data >= target_score int run scoreboard players set res int 0
execute if score light_gray sqsp.data >= target_score int run scoreboard players set res int 1
execute if score gray sqsp.data >= target_score int run scoreboard players set res int 2
execute if score black sqsp.data >= target_score int run scoreboard players set res int 3
execute if score brown sqsp.data >= target_score int run scoreboard players set res int 4
execute if score red sqsp.data >= target_score int run scoreboard players set res int 5
execute if score orange sqsp.data >= target_score int run scoreboard players set res int 6
execute if score yellow sqsp.data >= target_score int run scoreboard players set res int 7
execute if score lime sqsp.data >= target_score int run scoreboard players set res int 8
execute if score green sqsp.data >= target_score int run scoreboard players set res int 9
execute if score cyan sqsp.data >= target_score int run scoreboard players set res int 10
execute if score light_blue sqsp.data >= target_score int run scoreboard players set res int 11
execute if score blue sqsp.data >= target_score int run scoreboard players set res int 12
execute if score purple sqsp.data >= target_score int run scoreboard players set res int 13
execute if score magenta sqsp.data >= target_score int run scoreboard players set res int 14
execute if score pink sqsp.data >= target_score int run scoreboard players set res int 15
execute if score temp_cnt int matches 1 run scoreboard players set res int 16
execute if score res int matches -1 run return fail

# 胜利队伍
execute if score res int matches 0 as @a[tag=vp_gamer,team=sqsp.white] run function vp_core:player_types/winner/_be
execute if score res int matches 1 as @a[tag=vp_gamer,team=sqsp.light_gray] run function vp_core:player_types/winner/_be
execute if score res int matches 2 as @a[tag=vp_gamer,team=sqsp.gray] run function vp_core:player_types/winner/_be
execute if score res int matches 3 as @a[tag=vp_gamer,team=sqsp.black] run function vp_core:player_types/winner/_be
execute if score res int matches 4 as @a[tag=vp_gamer,team=sqsp.brown] run function vp_core:player_types/winner/_be
execute if score res int matches 5 as @a[tag=vp_gamer,team=sqsp.red] run function vp_core:player_types/winner/_be
execute if score res int matches 6 as @a[tag=vp_gamer,team=sqsp.orange] run function vp_core:player_types/winner/_be
execute if score res int matches 7 as @a[tag=vp_gamer,team=sqsp.yellow] run function vp_core:player_types/winner/_be
execute if score res int matches 8 as @a[tag=vp_gamer,team=sqsp.lime] run function vp_core:player_types/winner/_be
execute if score res int matches 9 as @a[tag=vp_gamer,team=sqsp.green] run function vp_core:player_types/winner/_be
execute if score res int matches 10 as @a[tag=vp_gamer,team=sqsp.cyan] run function vp_core:player_types/winner/_be
execute if score res int matches 11 as @a[tag=vp_gamer,team=sqsp.light_blue] run function vp_core:player_types/winner/_be
execute if score res int matches 12 as @a[tag=vp_gamer,team=sqsp.blue] run function vp_core:player_types/winner/_be
execute if score res int matches 13 as @a[tag=vp_gamer,team=sqsp.purple] run function vp_core:player_types/winner/_be
execute if score res int matches 14 as @a[tag=vp_gamer,team=sqsp.magenta] run function vp_core:player_types/winner/_be
execute if score res int matches 15 as @a[tag=vp_gamer,team=sqsp.pink] run function vp_core:player_types/winner/_be
execute if score res int matches 16 as @a[tag=vp_gamer,limit=1] run function vp_core:player_types/winner/_be
tellraw @a ["",{"text":"winner: ","color":"gold","bold":true},{"selector":"@a[tag=vp_winner]"}]
data modify storage vp_core:io game_state set value "rewarding"
# 奖励计时器
summon marker 0 0 0 {Tags:["vp_rewarding"],CustomName:"vp_rewarding"}
scoreboard players set @e[tag=vp_rewarding,limit=1] killtime 300