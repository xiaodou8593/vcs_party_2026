tag @s add abstaining
#为了避免跑动导致投票出现bug,跑动时禁止投票
execute if score @s moving matches 1.. run tag @s add moving
execute if entity @s[tag=moving] run function dictator:services/prevent_vot_abs
execute if entity @s[tag=return] run return fail

execute unless entity @s[tag=moving] anchored eyes positioned ^ ^ ^ as @a[distance=..10,tag=!abstaining,tag=!punished,limit=1,sort=nearest] facing entity @s eyes positioned as @s positioned ^ ^ ^4 rotated as @a[tag=abstaining,limit=1] positioned ^ ^ ^-3.8637 if entity @s[distance=..1.035] run tag @s add being_abstained
execute unless entity @s[tag=moving] unless entity @a[distance=..10,tag=!abstaining,tag=!punished,limit=1,sort=nearest] run tag @s add being_abstained
execute unless entity @s[tag=moving] anchored eyes positioned ^ ^ ^ as @a[distance=..10,tag=!abstaining,tag=!punished,limit=1,sort=nearest] facing entity @s eyes positioned as @s positioned ^ ^ ^4 rotated as @a[tag=abstaining,limit=1] positioned ^ ^ ^-3.8637 unless entity @s[distance=..1.035] as @a[tag=abstaining,limit=1] run tag @s add being_abstained
#execute if entity @s[tag=moving] run tag @s add being_abstained
scoreboard players remove @a[tag=being_abstained] vote 1
title @s title [{"text":"\u00a77\u00a7o你弃了"},{"selector":"@a[tag=being_abstained]","color": "gray","italic": true},{"text": "\u00a77\u00a7o一票!"}]
setblock 10 -64 0 air replace
setblock 10 -64 0 crimson_sign{front_text:{messages:[[{"selector":"@a[tag=abstaining,limit=1,sort=nearest]"},{"text": "弃了","color": "gold"},{"selector":"@a[tag=being_abstained]"},{"text": "一票！","color": "gold"}],'','','']}} replace
data modify storage dictator:pools daytimePool append value {string:""}
data modify storage dictator:pools daytimePool[-1].string set from block 10 -64 0 front_text.messages[0]
tag @s remove abstaining
tag @a remove being_abstained

#这个标签用于弃票的时候明牌
tag @s add have_abstained
#防止有人弃票被认为未投票
tag @s add have_voted
function dictator:services/clearvotecard