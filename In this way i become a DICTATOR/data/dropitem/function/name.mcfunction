setblock 10 -64 0 air replace
setblock 10 -64 0 crimson_sign{front_text:{messages:[{"selector":"@e[type=item,nbt=!{Item:{components:{\"minecraft:custom_data\":{\"named\":true}}}},limit=1,sort=nearest]"},'','','']}} replace
execute if data entity @s Item.components.minecraft:item_name run data modify entity @s CustomName set from entity @s Item.components.minecraft:item_name
execute unless data entity @s Item.components.minecraft:item_name run data modify entity @s CustomName set from block 10 -64 0 front_text.messages[0]
data modify entity @s CustomNameVisible set value true
data modify entity @s Item.components."minecraft:custom_data".named set value true