#colorful_memory:_set_player
# 初始化一名colorful_memory玩家
# 输入玩家为执行者

# 死亡/复活设置
function vp_core:player_space/_get
data modify storage vp_core:io result.death_func set value "colorful_memory:death_func"
data modify storage vp_core:io result.respawn_func set value "colorful_memory:respawn_func"
function vp_core:player_space/_store