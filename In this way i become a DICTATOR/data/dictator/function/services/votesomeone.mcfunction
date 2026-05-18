tag @s add voting
#execute anchored eyes positioned ^ ^ ^ as @a[distance=..10,tag=!test,limit=1,sort=nearest] facing entity @s eyes positioned as @s positioned ^ ^ ^4 rotated as @a[tag=test,limit=1] positioned ^ ^ ^3.8637 if entity @s[distance=..1.035] 
#为了避免跑动导致投票出现bug 
execute if score @s moving matches 1.. run tag @s add moving
execute if entity @s[tag=moving] run function dictator:services/prevent_vot_abs
execute if entity @s[tag=return] run return fail

execute unless entity @s[tag=moving] anchored eyes positioned ^ ^ ^ as @a[distance=..10,tag=!voting,tag=!punished,limit=1,sort=nearest] facing entity @s eyes positioned as @s positioned ^ ^ ^4 rotated as @a[tag=voting,limit=1] positioned ^ ^ ^-3.8637 if entity @s[distance=..1.035] run tag @s add being_voted
execute unless entity @s[tag=moving] unless entity @a[distance=..10,tag=!voting,tag=!punished,limit=1,sort=nearest] run tag @s add being_voted
execute unless entity @s[tag=moving] anchored eyes positioned ^ ^ ^ as @a[distance=..10,tag=!voting,tag=!punished,limit=1,sort=nearest] facing entity @s eyes positioned as @s positioned ^ ^ ^4 rotated as @a[tag=voting,limit=1] positioned ^ ^ ^-3.8637 unless entity @s[distance=..1.035] as @a[tag=voting,limit=1] run tag @s add being_voted
execute if entity @s[tag=moving] run tag @s add being_voted
execute if entity @s[tag=being_voted] run title @s title {"text":"\u00a77\u00a7o不能对自己投票！"}
execute unless entity @s[tag=being_voted] run scoreboard players add @a[tag=being_voted] vote 1
execute unless entity @s[tag=being_voted] run title @s title [{"text":"\u00a77\u00a7o你投票给了"},{"selector":"@a[tag=being_voted]","color": "gray","italic": true},{"text": "\u00a77\u00a7o!"}]
execute unless entity @s[tag=being_voted] run setblock 10 -64 0 air replace
execute unless entity @s[tag=being_voted] run setblock 10 -64 0 crimson_sign{front_text:{messages:[[{"selector":"@a[tag=voting,limit=1,sort=nearest]","color": "white"},{"text": "向","color": "gold"},{"selector":"@a[tag=being_voted]","color": "white"},{"text": "投了一票！","color": "gold"}],'','','']}} replace
execute unless entity @s[tag=being_voted] run data modify storage dictator:pools daytimePool append value {string:""}
execute unless entity @s[tag=being_voted] run data modify storage dictator:pools daytimePool[-1].string set from block 10 -64 0 front_text.messages[0]
execute unless entity @s[tag=being_voted] run function dictator:services/clearvotecard
execute unless entity @s[tag=being_voted] run tag @s add have_voted
tag @s remove voting
tag @s remove moving
#如果所有人都投了票就跳过
tag @a remove being_voted