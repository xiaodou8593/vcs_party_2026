#vp_hunger:items/powder_rod/main
# 火药钓竿主程序

# 获取临时对象
function vp_hunger:items/powder_rod/_get

# 右键钓竿获取浮漂
execute if score vp_use_fr int matches 1.. run return run function vp_hunger:items/powder_rod/get_bobber
# 如果爆炸时间当前游戏时间之后
execute if score vp_clock int <= next_clock int run function vp_hunger:items/powder_rod/find_bobber