#tellraw @a [{"text": "以下为弃牌堆内所有牌:","color": "gold"}]
execute if data storage dictator:pools nightPool[0] unless data storage dictator:pools nightPool[{stop:1b}] run data remove storage dictator:pools nightPool[0]

execute if data storage dictator:pools nightPool[0] unless data storage dictator:pools nightPool[{stop:1b}] run tellraw @a [{"storage":"dictator:pools","nbt":"nightPool[0].Item.components.minecraft:item_name","interpret":true}]
execute if data storage dictator:pools nightPool[0] unless data storage dictator:pools nightPool[{stop:1b}] run loot spawn 3.5 123.5 15.5 loot dictator:nogravitycard
execute as @e[nbt={Item:{components:{"minecraft:custom_data":{NoGravity:1b}}}}] run tag @s add temp_discard_item
execute as @e[nbt={Item:{components:{"minecraft:custom_data":{NoGravity:1b}}}}] run data modify entity @s Age set value -32768
execute as @e[nbt={Item:{components:{"minecraft:custom_data":{NoGravity:1b}}}}] run data modify entity @s PickupDelay set value 32767
execute as @e[nbt={Item:{components:{"minecraft:custom_data":{NoGravity:1b}}}}] run data modify entity @s Item set from storage dictator:pools nightPool[0].Item
#让循环停止
execute unless data storage dictator:pools nightPool[0] run data modify storage dictator:pools nightPool set value [{stop:1b}]
#递归
execute if data storage dictator:pools nightPool[0] unless data storage dictator:pools nightPool[{stop:1b}] run function dictator:services/aboutdiscard/discarddisplay