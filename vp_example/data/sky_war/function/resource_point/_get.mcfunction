#sky_war:resource_point/_get
# 实体对象赋值到临时对象
# 输入执行实体

data modify storage sky_war:io resource_item set from entity @s data.resource_item
data modify storage sky_war:io resource_base set from entity @s data.resource_base
scoreboard players operation resource_cd int = @s resource_cd
scoreboard players operation resource_timer int = @s resource_timer
scoreboard players operation max_count int = @s max_count