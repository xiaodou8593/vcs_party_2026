execute unless score $stage int matches 3 run tellraw @s {"text":"\u00a77\u00a7o现在还不是弃牌时间！"}
#execute if score $stage int matches 3 run
#CMD4440001:dictator  CMD4440002:jester  CMD4440003:revolutionist  CMD4440004:noble  CMD4440005:assassin  CMD4440006:clergy  CMD4440007:crowd  CMD4440008:vote  CMD4440009:abstain
#[tag=have_abstained]

#弃牌处理
execute if score $stage int matches 3 unless score @s discard_times matches ..0 run data modify storage dictator:pools nightPool append value {Item:{}}
execute if score $stage int matches 3 unless score @s discard_times matches ..0 run data modify storage dictator:pools nightPool[-1].Item set from entity @s SelectedItem

#明牌处理
execute if score $stage int matches 3 unless score @s discard_times matches ..0 run tag @s add discarding
execute if score $stage int matches 3 unless score @s discard_times matches ..0 run setblock 10 -64 0 air replace
execute if score $stage int matches 3 unless score @s discard_times matches ..0 run setblock 10 -64 0 crimson_sign{front_text:{messages:[[{"selector":"@a[tag=have_abstained,tag=discarding,limit=1,sort=nearest]"}],'','','']}} replace
execute if score $stage int matches 3 unless score @s discard_times matches ..0 run tag @s remove discarding

execute if score $stage int matches 3 unless score @s discard_times matches ..0 if entity @s[tag=have_abstained] run data modify storage dictator:pools nightPoolOpen append value {Item:{},Player:""}
execute if score $stage int matches 3 unless score @s discard_times matches ..0 if entity @s[tag=have_abstained] run data modify storage dictator:pools nightPoolOpen[-1].Item set from entity @s SelectedItem
execute if score $stage int matches 3 unless score @s discard_times matches ..0 if entity @s[tag=have_abstained] run data modify storage dictator:pools nightPoolOpen[-1].Player set from block 10 -64 0 front_text.messages[0]

#乱卡bug的惩罚
execute if score $stage int matches 3 unless score @s selected_cardtype matches 1..7 run tag @s remove have_discarded
execute if score $stage int matches 3 unless score @s selected_cardtype matches 1..7 run tellraw @s {"text": "\u00a77\u00a7o又给系统搁这卡bug呐？"}
execute if score $stage int matches 3 unless score @s selected_cardtype matches 1..7 run scoreboard players add @s punishment 1
execute if score $stage int matches 3 unless score @s selected_cardtype matches 1..7 run tellraw @s [{"text": "\u00a77\u00a7o事不过三，这是第"},{"color": "red","score":{"name":"@s","objective":"punishment"}},{"text":"\u00a77\u00a7o次警告"}]
execute if score @s punishment matches 4.. at @s run function dictator:services/punish

#清理卡牌处理
execute if score $stage int matches 3 unless score @s discard_times matches ..0 run title @s title [{"text":"\u00a77\u00a7o你弃掉了"},{"nbt":"SelectedItem.components.minecraft:item_name","entity": "@s","interpret": true}]
execute if score $stage int matches 3 unless score @s discard_times matches ..0 run item replace entity @s weapon.mainhand with air
execute if score $stage int matches 3 unless score @s discard_times matches ..0 run scoreboard players remove @s discard_times 1
execute if score $stage int matches 3 if score @s discard_times matches ..0 run tellraw @s {"text":"\u00a77\u00a7o你已经弃完你应当弃的牌了！"}