data modify storage vdc:inv 1 set value [[],[],[]]
data modify storage vdc:inv 1[0] set from entity @s Inventory
data modify storage vdc:inv 1[1] set from entity @s EnderItems
data modify storage vdc:inv 1[2] set from entity @s equipment
execute if data storage vdc:inv 1[0][0] run data modify storage vdc:inv 1[0][].components."minecraft:custom_data".inv set value 1b
execute if data storage vdc:inv 1[1][0] run data modify storage vdc:inv 1[1][].components."minecraft:custom_data".ender set value 1b
execute if data storage vdc:inv 1[2][0] run data modify storage vdc:inv 1[-1][].components."minecraft:custom_data".equipment set value 1b