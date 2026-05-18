#sqsp_vp:_set_player
# 初始化一名sqsp_vp玩家
# 输入玩家为执行者

function sqsp:mod-flow/_start

# 死亡/复活设置
function vp_core:player_space/_get
data modify storage vp_core:io result.death_func set value "sqsp:mod-flow/_dead"
data modify storage vp_core:io result.respawn_func set value ""
function vp_core:player_space/_store