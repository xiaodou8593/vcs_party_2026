execute unless entity @s[tag=punishonce] run tellraw @s [{"text":"\u00a77\u00a7o由于你一直摆烂进行不弃牌\u00a77\u00a7o，已自动帮你弃置"},{"score":{"objective": "discard_times","name": "@s"}},{"text":"\u00a77\u00a7o张牌！"}]
#惩罚处理
execute unless entity @s[tag=punishonce] run scoreboard players add @s punishment 1
execute unless entity @s[tag=punishonce] if score @s punishment matches ..3 run tellraw @s [{"text": "\u00a77\u00a7o事不过三，这是第"},{"color": "red","score":{"name":"@s","objective":"punishment"}},{"text":"\u00a77\u00a7o次警告"}]
execute if score @s punishment matches 4.. at @s run function dictator:services/punish

#公告/随机弃票处理

execute store result score $tmp int run random value 1..7

#明牌玩家名字处理
tag @s add rnddiscard
execute unless score @s discard_times matches ..0 run setblock 10 -64 0 air replace
execute unless score @s discard_times matches ..0 run setblock 10 -64 0 crimson_sign{front_text:{messages:[[{"selector":"@a[tag=have_abstained,tag=rnddiscard,limit=1,sort=nearest]"}],'','','']}} replace
tag @s[tag=rnddiscard] remove rnddiscard

#对号入座
execute if score $tmp int matches 1 if data entity @s Inventory[].components."minecraft:custom_data"{cardtype:1} run tellraw @s [{"text":"\u00a77\u00a7o你弃掉了"},{"nbt":"Inventory[].components{\"minecraft:custom_data\":{cardtype:1}}.\"minecraft:item_name\"","entity": "@s","interpret": true}]
execute if score $tmp int matches 1 if data entity @s Inventory[].components."minecraft:custom_data"{cardtype:1} unless score @s discard_times matches ..0 run data modify storage dictator:pools nightPool append value {Item:{}}
execute if score $tmp int matches 1 if data entity @s Inventory[].components."minecraft:custom_data"{cardtype:1} unless score @s discard_times matches ..0 run data modify storage dictator:pools nightPool[-1].Item set from entity @s Inventory[{components:{"minecraft:custom_data":{cardtype:1}}}]
execute if score $tmp int matches 1 if data entity @s Inventory[].components."minecraft:custom_data"{cardtype:1} unless score @s discard_times matches ..0 if entity @s[tag=have_abstained] run data modify storage dictator:pools nightPoolOpen append value {Item:{},Player:""}
execute if score $tmp int matches 1 if data entity @s Inventory[].components."minecraft:custom_data"{cardtype:1} unless score @s discard_times matches ..0 if entity @s[tag=have_abstained] run data modify storage dictator:pools nightPoolOpen[-1].Item set from entity @s Inventory[{components:{"minecraft:custom_data":{cardtype:1}}}]
execute if score $tmp int matches 1 if data entity @s Inventory[].components."minecraft:custom_data"{cardtype:1} store success score $success_rnd_discard boolean run clear @s carrot_on_a_stick[custom_data={cardtype:1}] 1

execute if score $tmp int matches 2 if data entity @s Inventory[].components."minecraft:custom_data"{cardtype:2} run tellraw @s [{"text":"\u00a77\u00a7o你弃掉了"},{"nbt":"Inventory[].components{\"minecraft:custom_data\":{cardtype:2}}.\"minecraft:item_name\"","entity": "@s","interpret": true}]
execute if score $tmp int matches 2 if data entity @s Inventory[].components."minecraft:custom_data"{cardtype:2} unless score @s discard_times matches ..0 run data modify storage dictator:pools nightPool append value {Item:{}}
execute if score $tmp int matches 2 if data entity @s Inventory[].components."minecraft:custom_data"{cardtype:2} unless score @s discard_times matches ..0 run data modify storage dictator:pools nightPool[-1].Item set from entity @s Inventory[{components:{"minecraft:custom_data":{cardtype:2}}}]
execute if score $tmp int matches 2 if data entity @s Inventory[].components."minecraft:custom_data"{cardtype:2} unless score @s discard_times matches ..0 if entity @s[tag=have_abstained] run data modify storage dictator:pools nightPoolOpen append value {Item:{},Player:""}
execute if score $tmp int matches 2 if data entity @s Inventory[].components."minecraft:custom_data"{cardtype:2} unless score @s discard_times matches ..0 if entity @s[tag=have_abstained] run data modify storage dictator:pools nightPoolOpen[-1].Item set from entity @s Inventory[{components:{"minecraft:custom_data":{cardtype:2}}}]
execute if score $tmp int matches 2 if data entity @s Inventory[].components."minecraft:custom_data"{cardtype:2} store success score $success_rnd_discard boolean run clear @s carrot_on_a_stick[custom_data={cardtype:2}] 1

execute if score $tmp int matches 3 if data entity @s Inventory[].components."minecraft:custom_data"{cardtype:3} run tellraw @s [{"text":"\u00a77\u00a7o你弃掉了"},{"nbt":"Inventory[].components{\"minecraft:custom_data\":{cardtype:3}}.\"minecraft:item_name\"","entity": "@s","interpret": true}]
execute if score $tmp int matches 3 if data entity @s Inventory[].components."minecraft:custom_data"{cardtype:3} unless score @s discard_times matches ..0 run data modify storage dictator:pools nightPool append value {Item:{}}
execute if score $tmp int matches 3 if data entity @s Inventory[].components."minecraft:custom_data"{cardtype:3} unless score @s discard_times matches ..0 run data modify storage dictator:pools nightPool[-1].Item set from entity @s Inventory[{components:{"minecraft:custom_data":{cardtype:3}}}]
execute if score $tmp int matches 3 if data entity @s Inventory[].components."minecraft:custom_data"{cardtype:3} unless score @s discard_times matches ..0 if entity @s[tag=have_abstained] run data modify storage dictator:pools nightPoolOpen append value {Item:{},Player:""}
execute if score $tmp int matches 3 if data entity @s Inventory[].components."minecraft:custom_data"{cardtype:3} unless score @s discard_times matches ..0 if entity @s[tag=have_abstained] run data modify storage dictator:pools nightPoolOpen[-1].Item set from entity @s Inventory[{components:{"minecraft:custom_data":{cardtype:3}}}]
execute if score $tmp int matches 3 if data entity @s Inventory[].components."minecraft:custom_data"{cardtype:3} store success score $success_rnd_discard boolean run clear @s carrot_on_a_stick[custom_data={cardtype:3}] 1

execute if score $tmp int matches 4 if data entity @s Inventory[].components."minecraft:custom_data"{cardtype:4} run tellraw @s [{"text":"\u00a77\u00a7o你弃掉了"},{"nbt":"Inventory[].components{\"minecraft:custom_data\":{cardtype:4}}.\"minecraft:item_name\"","entity": "@s","interpret": true}]
execute if score $tmp int matches 4 if data entity @s Inventory[].components."minecraft:custom_data"{cardtype:4} unless score @s discard_times matches ..0 run data modify storage dictator:pools nightPool append value {Item:{}}
execute if score $tmp int matches 4 if data entity @s Inventory[].components."minecraft:custom_data"{cardtype:4} unless score @s discard_times matches ..0 run data modify storage dictator:pools nightPool[-1].Item set from entity @s Inventory[{components:{"minecraft:custom_data":{cardtype:4}}}]
execute if score $tmp int matches 4 if data entity @s Inventory[].components."minecraft:custom_data"{cardtype:4} unless score @s discard_times matches ..0 if entity @s[tag=have_abstained] run data modify storage dictator:pools nightPoolOpen append value {Item:{},Player:""}
execute if score $tmp int matches 4 if data entity @s Inventory[].components."minecraft:custom_data"{cardtype:4} unless score @s discard_times matches ..0 if entity @s[tag=have_abstained] run data modify storage dictator:pools nightPoolOpen[-1].Item set from entity @s Inventory[{components:{"minecraft:custom_data":{cardtype:4}}}]
execute if score $tmp int matches 4 if data entity @s Inventory[].components."minecraft:custom_data"{cardtype:4} store success score $success_rnd_discard boolean run clear @s carrot_on_a_stick[custom_data={cardtype:4}] 1

execute if score $tmp int matches 5 if data entity @s Inventory[].components."minecraft:custom_data"{cardtype:5} run tellraw @s [{"text":"\u00a77\u00a7o你弃掉了"},{"nbt":"Inventory[].components{\"minecraft:custom_data\":{cardtype:5}}.\"minecraft:item_name\"","entity": "@s","interpret": true}]
execute if score $tmp int matches 5 if data entity @s Inventory[].components."minecraft:custom_data"{cardtype:5} unless score @s discard_times matches ..0 run data modify storage dictator:pools nightPool append value {Item:{}}
execute if score $tmp int matches 5 if data entity @s Inventory[].components."minecraft:custom_data"{cardtype:5} unless score @s discard_times matches ..0 run data modify storage dictator:pools nightPool[-1].Item set from entity @s Inventory[{components:{"minecraft:custom_data":{cardtype:5}}}]
execute if score $tmp int matches 5 if data entity @s Inventory[].components."minecraft:custom_data"{cardtype:5} unless score @s discard_times matches ..0 if entity @s[tag=have_abstained] run data modify storage dictator:pools nightPoolOpen append value {Item:{},Player:""}
execute if score $tmp int matches 5 if data entity @s Inventory[].components."minecraft:custom_data"{cardtype:5} unless score @s discard_times matches ..0 if entity @s[tag=have_abstained] run data modify storage dictator:pools nightPoolOpen[-1].Item set from entity @s Inventory[{components:{"minecraft:custom_data":{cardtype:5}}}]
execute if score $tmp int matches 5 if data entity @s Inventory[].components."minecraft:custom_data"{cardtype:5} store success score $success_rnd_discard boolean run clear @s carrot_on_a_stick[custom_data={cardtype:5}] 1

execute if score $tmp int matches 6 if data entity @s Inventory[].components."minecraft:custom_data"{cardtype:6} run tellraw @s [{"text":"\u00a77\u00a7o你弃掉了"},{"nbt":"Inventory[].components{\"minecraft:custom_data\":{cardtype:6}}.\"minecraft:item_name\"","entity": "@s","interpret": true}]
execute if score $tmp int matches 6 if data entity @s Inventory[].components."minecraft:custom_data"{cardtype:6} unless score @s discard_times matches ..0 run data modify storage dictator:pools nightPool append value {Item:{}}
execute if score $tmp int matches 6 if data entity @s Inventory[].components."minecraft:custom_data"{cardtype:6} unless score @s discard_times matches ..0 run data modify storage dictator:pools nightPool[-1].Item set from entity @s Inventory[{components:{"minecraft:custom_data":{cardtype:6}}}]
execute if score $tmp int matches 6 if data entity @s Inventory[].components."minecraft:custom_data"{cardtype:6} unless score @s discard_times matches ..0 if entity @s[tag=have_abstained] run data modify storage dictator:pools nightPoolOpen append value {Item:{},Player:""}
execute if score $tmp int matches 6 if data entity @s Inventory[].components."minecraft:custom_data"{cardtype:6} unless score @s discard_times matches ..0 if entity @s[tag=have_abstained] run data modify storage dictator:pools nightPoolOpen[-1].Item set from entity @s Inventory[{components:{"minecraft:custom_data":{cardtype:6}}}]
execute if score $tmp int matches 6 if data entity @s Inventory[].components."minecraft:custom_data"{cardtype:6} store success score $success_rnd_discard boolean run clear @s carrot_on_a_stick[custom_data={cardtype:6}] 1

execute if score $tmp int matches 7 if data entity @s Inventory[].components."minecraft:custom_data"{cardtype:7} run tellraw @s [{"text":"\u00a77\u00a7o你弃掉了"},{"nbt":"Inventory[].components{\"minecraft:custom_data\":{cardtype:7}}.\"minecraft:item_name\"","entity": "@s","interpret": true}]
execute if score $tmp int matches 7 if data entity @s Inventory[].components."minecraft:custom_data"{cardtype:7} unless score @s discard_times matches ..0 run data modify storage dictator:pools nightPool append value {Item:{}}
execute if score $tmp int matches 7 if data entity @s Inventory[].components."minecraft:custom_data"{cardtype:7} unless score @s discard_times matches ..0 run data modify storage dictator:pools nightPool[-1].Item set from entity @s Inventory[{components:{"minecraft:custom_data":{cardtype:7}}}]
execute if score $tmp int matches 7 if data entity @s Inventory[].components."minecraft:custom_data"{cardtype:7} unless score @s discard_times matches ..0 if entity @s[tag=have_abstained] run data modify storage dictator:pools nightPoolOpen append value {Item:{},Player:""}
execute if score $tmp int matches 7 if data entity @s Inventory[].components."minecraft:custom_data"{cardtype:7} unless score @s discard_times matches ..0 if entity @s[tag=have_abstained] run data modify storage dictator:pools nightPoolOpen[-1].Item set from entity @s Inventory[{components:{"minecraft:custom_data":{cardtype:7}}}]
execute if score $tmp int matches 7 if data entity @s Inventory[].components."minecraft:custom_data"{cardtype:7} store success score $success_rnd_discard boolean run clear @s carrot_on_a_stick[custom_data={cardtype:7}] 1
execute if data storage dictator:pools nightPool[].Slot run data remove storage dictator:pools nightPool[].Slot
execute if data storage dictator:pools nightPoolOpen[].Slot run data remove storage dictator:pools nightPoolOpen[].Slot

execute if score $success_rnd_discard boolean matches 1 unless score @s discard_times matches ..0 if entity @s[tag=have_abstained] run data modify storage dictator:pools nightPoolOpen[-1].Player set from block 10 -64 0 front_text.messages[0]

execute if score $success_rnd_discard boolean matches 1 run scoreboard players remove @s discard_times 1

scoreboard players set $success_rnd_discard boolean 0
scoreboard players set $tmp int 0 
#时刻注意刷新票数
execute as @a run scoreboard players operation @s vote_display = @s vote
#防止多加了惩罚次数
tag @s add punishonce
#递归弃牌
execute if score @s discard_times matches 1.. run function dictator:services/randomdiscard