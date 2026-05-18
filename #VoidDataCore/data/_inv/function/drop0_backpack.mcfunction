summon item ~ ~ ~ {Item:{id:"structure_void",Count:1,components:{"minecraft:custom_data":{tags:["view_only"]}}},Tags:["temp"]}
data modify entity @e[limit=1,tag=temp] Item set from storage vdc:inv 0.Backpack[0]
data remove storage vdc:inv 0.Backpack[0]
tag @e remove temp
execute if data storage vdc:inv 0.Backpack[0] run function _inv:drop0_backpack