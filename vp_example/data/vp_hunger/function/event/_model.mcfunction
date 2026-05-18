#vp_hunger:event/_model
# 使用临时对象构建数据模板
# 输出数据模板storage vp_hunger:io result

data modify storage vp_hunger:io result set value {hunger_uuid:"", event_state:"", event_next:"", event_cd:0, event_timer:0, event_cnt:0}

data modify storage vp_hunger:io result.hunger_uuid set from storage vp_hunger:io hunger_uuid
data modify storage vp_hunger:io result.event_state set from storage vp_hunger:io event_state
data modify storage vp_hunger:io result.event_next set from storage vp_hunger:io event_next
execute store result storage vp_hunger:io result.event_cd int 1 run scoreboard players get event_cd int
execute store result storage vp_hunger:io result.event_timer int 1 run scoreboard players get event_timer int
execute store result storage vp_hunger:io result.event_cnt int 1 run scoreboard players get event_cnt int