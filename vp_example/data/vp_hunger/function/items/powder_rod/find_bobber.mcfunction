#vp_hunger:items/powder_rod/find_bobber
# vp_hunger:items/powder_rod/main调用

# 副手必须持有火药
execute unless data storage vp_core:io equ.offhand{id:"minecraft:gunpowder"} run return run function vp_hunger:items/powder_rod/stop_bobber

tag @s add tmp
data modify entity 0-0-0-0-1 Thrower set from storage vp_hunger:io bobber_uuid
execute as 0-0-0-0-1 on origin at @s run function vp_hunger:items/powder_rod/render_bobber
tag @s remove tmp
# 如果没有找到浮漂
execute if score res int matches 0 run function vp_hunger:items/powder_rod/stop_bobber