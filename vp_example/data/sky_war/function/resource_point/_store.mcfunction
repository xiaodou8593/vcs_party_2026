#sky_war:resource_point/_store
# 临时对象赋值到实体对象
# 输入执行实体

data modify entity @s data.resource_item set from storage sky_war:io resource_item
data modify entity @s data.resource_base set from storage sky_war:io resource_base
scoreboard players operation @s resource_cd = resource_cd int
scoreboard players operation @s resource_timer = resource_timer int
scoreboard players operation @s max_count = max_count int