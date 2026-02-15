#vp_hunger:event/waiting
# vp_hunger:event/main调用

execute if score event_timer int matches 1.. run return fail
# 状态跳转
data modify storage vp_hunger:io event_state set from storage vp_hunger:io event_next
execute if data storage vp_hunger:io {event_state:"supply"} run function vp_hunger:event/supply_start
execute if data storage vp_hunger:io {event_state:"hunger"} run function vp_hunger:event/hunger_start
scoreboard players set event_cd int 500
scoreboard players operation event_timer int = event_cd int