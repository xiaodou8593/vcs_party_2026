#sky_war:_set_items
# 设置玩家背包物品

clear @s *[minecraft:custom_data~{sw_sys_item:1b}]
item replace entity @s armor.chest with minecraft:elytra[minecraft:unbreakable={}]
scoreboard players set @s sw_fw_timer 3
scoreboard players set @s sw_sb_timer 3

execute if score @s sw_pro matches 0 run function sky_war:pro_sys/steel_sword/_gain
execute if score @s sw_pro matches 1 run function sky_war:pro_sys/flame_bow/_gain
execute if score @s sw_pro matches 2 run function sky_war:pro_sys/laser_bow/_gain
execute if score @s sw_pro matches 3 run function sky_war:pro_sys/angel_bow/_gain
execute if score @s sw_pro matches 4 run function sky_war:pro_sys/sky_sword/_gain