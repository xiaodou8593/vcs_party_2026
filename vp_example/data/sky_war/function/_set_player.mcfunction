#sky_war:_set_player
# 初始化一名sky_war玩家
# 输入玩家为执行者

# 重生点设置
data modify entity @e[tag=math_marker,limit=1] Pos set from storage vp_core:io field_center
execute at @e[tag=math_marker,limit=1] run spawnpoint @s ~ ~256 ~
tp @e[tag=math_marker,limit=1] 0 0 0

# 死亡/复活设置
function vp_core:player_space/_get
data modify storage vp_core:io result.death_func set value "sky_war:death_func"
data modify storage vp_core:io result.respawn_func set value "sky_war:respawn_func"
function vp_core:player_space/_store

# 随机选择职业