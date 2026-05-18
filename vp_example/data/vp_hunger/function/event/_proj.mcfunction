#vp_hunger:event/_proj
# 把数据模板投射到临时对象
# 输入数据模板storage vp_hunger:io input

data modify storage vp_hunger:io hunger_uuid set from storage vp_hunger:io input.hunger_uuid
data modify storage vp_hunger:io event_state set from storage vp_hunger:io input.event_state
data modify storage vp_hunger:io event_next set from storage vp_hunger:io input.event_next
execute store result score event_cd int run data get storage vp_hunger:io input.event_cd
execute store result score event_timer int run data get storage vp_hunger:io input.event_timer
execute store result score event_cnt int run data get storage vp_hunger:io input.event_cnt