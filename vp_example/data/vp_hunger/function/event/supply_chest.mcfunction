#vp_hunger:event/supply_chest
# vp_hunger:event/supply_start调用

setblock ~ ~ ~ chest

# 补给装甲
execute store result score inp int run random value 0..3
data modify storage vp_core:io input set from storage vp_hunger:class armor_supply
function vp_core:utils/_fill_chest
data modify block ~ ~ ~ Items append from storage vp_core:io result[]

# 补给工具
execute store result score inp int run random value 0..2
data modify storage vp_core:io input set from storage vp_hunger:class tools_supply
function vp_core:utils/_fill_chest
data modify block ~ ~ ~ Items append from storage vp_core:io result[]

# 补给食物
execute store result score inp int run random value 5..16
data modify storage vp_core:io input set from storage vp_hunger:class food_supply
function vp_core:utils/_fill_chest
data modify block ~ ~ ~ Items append from storage vp_core:io result[]

# 补给武器
execute store result score inp int run random value 0..2
data modify storage vp_core:io input set from storage vp_hunger:class weapon_supply
function vp_core:utils/_fill_chest
data modify block ~ ~ ~ Items append from storage vp_core:io result[]

item replace entity @s container.0 with minecraft:glass
data modify entity @s transformation.translation set value [0.5f,0.5f,0.5f]
data modify entity @s Glowing set value 1b
team join vp_hunger_supply @s

function vp_core:utils/waypoint/_new
waypoint modify @e[tag=result,limit=1] color light_purple
tag @e[tag=result] add vp_hunger_event_points