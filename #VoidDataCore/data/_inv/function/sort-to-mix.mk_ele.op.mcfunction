data modify storage vdc:inv 1 set value {Raw:[[],[],[]],Mix:[]}
data modify storage vdc:inv 1.Raw[0] set from entity @s Inventory
data modify storage vdc:inv 1.Raw[1] set from entity @s EnderItems
data modify storage vdc:inv 1.Raw[2] set from entity @s equipment
execute if data storage vdc:inv 1.Raw[0][0] run data modify storage vdc:inv 1.Raw[0][].inv set value 1b
execute if data storage vdc:inv 1.Raw[1][0] run data modify storage vdc:inv 1.Raw[1][].ender set value 1b
execute if data storage vdc:inv 1.Raw[2][0] run data modify storage vdc:inv 1.Raw[-1][].equipment set value 1b
data modify storage vdc:inv 1.Mix append from storage vdc:inv 1.Raw[][]