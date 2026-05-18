#sky_war:_del_async_start
# 开始析构游戏实例

data modify storage vp_core:io game_state set value "clearing"

team remove red
team remove blue

# 生成area_clear构造器
data modify storage vp_core:io input set from storage vp_core:class area_clear_plate
execute store result score temp_size int run data get storage vp_core:io field_size
execute store result score temp_height int run data get storage vp_core:io field_height
execute store result storage vp_core:io input.field_size int 1 run scoreboard players add temp_size int 1
execute store result storage vp_core:io input.field_height int 1 run scoreboard players add temp_height int 1
data modify storage vp_core:io input.field_center set from storage vp_core:io field_center
function vp_core:constructors/area_clear/_new
execute as @e[tag=result,limit=1] run function marker_control:data/_get
data modify storage marker_control:io result.tick_func set value "vp_core:constructors/area_clear/main"
execute as @e[tag=result,limit=1] run function marker_control:data/_store
tag @e[tag=result,limit=1] add entity_ticked

# 清理资源点
kill @e[type=item,tag=sw_resource]

scoreboard objectives remove sw_respawn_timer
scoreboard objectives remove sw_fw_timer
scoreboard objectives remove sw_sb_timer
scoreboard objectives remove sw_score
scoreboard objectives remove sw_team
scoreboard objectives remove sw_pro

bossbar remove minecraft:sw_timer

# 调用析构主程序
schedule function sky_war:_del_async_main 1t replace