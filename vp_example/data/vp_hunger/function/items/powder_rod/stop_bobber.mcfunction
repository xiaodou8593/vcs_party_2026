#vp_hunger:items/powder_rod/stop_bobber
# vp_hunger:items/powder_rod/find_bobber调用

scoreboard players operation next_clock int = vp_clock int
# 储存已经修改的钓竿临时对象
function vp_hunger:items/powder_rod/_store