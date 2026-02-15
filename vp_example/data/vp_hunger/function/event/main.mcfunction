#vp_hunger:event/main
# 实例主程序

# 计时程序
scoreboard players remove event_timer int 1

# 状态机程序
data modify storage vp_hunger:io event_temp set from storage vp_hunger:io event_state
execute if data storage vp_hunger:io {event_temp:"waiting"} run function vp_hunger:event/waiting
execute if data storage vp_hunger:io {event_temp:"supply"} run function vp_hunger:event/supply
execute if data storage vp_hunger:io {event_temp:"hunger"} run function vp_hunger:event/hunger

# 更新显示
function vp_hunger:event/_update_bossbar