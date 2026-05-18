#vp_hunger:event/hunger_start
# vp_hunger:event/waiting调用

scoreboard players add event_cnt int 1

execute as @a[tag=vp_gamer,limit=1,sort=random] run function vp_hunger:event/hunger_player
data modify storage vp_hunger:io event_next set value "supply"