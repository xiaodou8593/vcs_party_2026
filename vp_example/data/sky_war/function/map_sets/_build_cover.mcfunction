#sky_war:map_sets/_build_cover
# 建造防空盖
# 传入玩家为执行者

execute if score @s sw_team matches 0 run function sky_war:map_sets/red_cover/_gen
execute if score @s sw_team matches 1 run function sky_war:map_sets/blue_cover/_gen
teammsg 建造了防空盖