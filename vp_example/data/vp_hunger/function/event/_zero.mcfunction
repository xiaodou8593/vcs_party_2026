#vp_hunger:event/_zero
# 把临时对象的全部数据置0

data modify storage vp_hunger:io hunger_uuid set value ""
data modify storage vp_hunger:io event_state set value ""
data modify storage vp_hunger:io event_next set value ""
scoreboard players set event_cd int 0
scoreboard players set event_timer int 0
scoreboard players set event_cnt int 0