#sky_war:_back_home
# 回基地
# 以玩家为执行者

data modify entity @e[tag=math_marker,limit=1] Pos set from storage vp_core:io field_center
execute if entity @s[team=red] at @e[tag=math_marker,limit=1] run tp @s ~116.0 ~320.0 ~49.5
execute if entity @s[team=blue] at @e[tag=math_marker,limit=1] run tp @s ~-38.0 ~320.0 ~50.5
tp @e[tag=math_marker,limit=1] 0 0 0