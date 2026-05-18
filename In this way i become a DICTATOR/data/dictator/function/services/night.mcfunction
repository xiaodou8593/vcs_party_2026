execute if score $current_time int matches ..-1 run time set midnight
execute if score $current_time int matches ..-1 run scoreboard players operation @a discard_times = $discardcount int
execute if score $current_time int matches ..-1 run title @a title {"text": "\u00a71黑夜\u00a7r到了"}
execute if score $current_time int matches ..-1 run title @a subtitle [{"text": "请右键你要弃置的身份牌,今天你要弃"},{"score":{"name":"$discardcount","objective":"int"}},{"text": "张"}]

execute if score $current_time int matches ..-1 run scoreboard players operation $current_time int = $discard_time int
execute if score $current_time int matches 0 run scoreboard players add $stage int 1
execute if score $stage int matches 3 as @a if score @s discard_times matches ..0 run tag @s add have_discarded
#如果所有人都已经弃票就把时间基本清空
execute unless score $current_time int matches 0 unless entity @a[tag=!have_discarded,gamemode=!spectator] run scoreboard players set $current_time int 1
#暂停之前先让摆烂的玩家随机弃牌
execute if score $current_time int matches 0 as @a if score @s discard_times matches 1.. run function dictator:services/randomdiscard
#在暂停之前先列举出玩家的弃票情况
execute if score $current_time int matches 0 run tellraw @a [{"text": "以下为弃牌堆内所有牌:","color": "gold"}]
execute if score $current_time int matches 0 run function dictator:services/aboutdiscard/discarddisplay
execute if entity @a[tag=have_abstained] if score $current_time int matches 0 run tellraw @a [{"text": "由于","color": "gold"},{"selector":"@a[tag=have_abstained]"},{"text": "白天选择弃票，现公布其在弃牌堆中所弃身份牌:","color": "gold"}]
execute unless entity @a[tag=have_abstained] if score $current_time int matches 0 run tellraw @a [{"text": "由于无人在白天选择弃票，不公布任何玩家在弃牌堆中所弃身份牌。","color": "gold"}]
execute if score $current_time int matches 0 if entity @a[tag=have_abstained] run function dictator:services/aboutdiscard/seendiscarddisplay
#暂停给其他重要过场留下空间
execute if score $current_time int matches 0 run scoreboard players set $gamepause boolean 1
#暂停时候把玩家tp到弃牌洞(放在time/tick_real里了)
#execute if score $gamepause boolean matches 1 if score $current_time int matches 0 as @a[tag=!punished] at @s run function dictator:services/aboutdiscard/lookatdiscardcave

execute if score $current_time int matches 0 run tellraw @a {"text": "\u00a76请观看弃牌堆...二十秒后进行下一阶段"}

#暂停解除
execute if score $current_time int matches 0 run schedule function dictator:services/addday 20s
execute if score $current_time int matches 0 run scoreboard players set $current_time int -1