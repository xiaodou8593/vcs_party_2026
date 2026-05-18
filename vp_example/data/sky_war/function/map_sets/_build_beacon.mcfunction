#sky_war:map_sets/_build_beacon
# 建造警报信标
# 传入玩家为执行者

execute if score @s sw_team matches 0 run function sky_war:map_sets/red_beacon/_gen
execute if score @s sw_team matches 1 run function sky_war:map_sets/blue_beacon/_gen
teammsg 建造了警报信标