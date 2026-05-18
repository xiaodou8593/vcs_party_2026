#sky_war:main
# vp_game主程序

# 低频时钟
scoreboard players add @e[tag=sw_modular] vp_modular 1
scoreboard players operation @e[tag=sw_modular] vp_modular %= 10 int

# 地图设施低频程序
scoreboard players operation temp_mod int = vp_clock int
scoreboard players operation temp_mod int %= 4 int
execute if score temp_mod int matches 3 run function sky_war:map_sets/main_low

# 玩家计时
execute as @a[scores={vp_modular=0}] run function sky_war:timer_main

# 资源点计时
execute as @e[tag=sw_resource_point,scores={vp_modular=0}] run function sky_war:resource_point/main

# 火球主程序
execute as @e[tag=sw_fireball,type=minecraft:fireball] run function sky_war:fireball/main

# 烟花导弹
execute as @e[tag=sw_missile] at @s run function sky_war:missile/main

# 箭主程序
execute as @e[type=#minecraft:arrows] run function sky_war:arrow/main

data modify storage sky_war:io temp_state set from storage vp_core:io game_state
# 选择状态分支
execute if data storage sky_war:io {temp_state:"prepared"} run function sky_war:start_game
execute if data storage sky_war:io {temp_state:"running"} run function sky_war:running
execute if data storage sky_war:io {temp_state:"rewarding"} run function sky_war:rewarding