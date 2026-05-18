scoreboard players set $crowdwin boolean 0
tp @a[team=assassin,tag=assassinwinner] -3.5 135 24.5
tp @a[team=noble] -3.5 135 24.5
gamemode adventure @a[team=assassin,tag=assassinwinner]
gamemode adventure @a[team=noble]
execute as @a at @s run playsound entity.wolf.growl player @s
execute as @a at @s run playsound minecraft:entity.vindicator.ambient player @s
time set midnight
title @a title [{"text":"暗杀者","color": "dark_gray"},{"text": "、","color": "white"},{"text": "贵族","color": "aqua"},{"text": "获胜！","color": "white"}]
summon wolf 0 135 23.5 {NoAI:1b,DeathLootTable:"dictator:empty"}
summon vindicator 1 135 26.5 {NoAI:1b,DeathLootTable:"dictator:empty"}
summon wolf -3.5 135 26.5 {NoAI:1b,DeathLootTable:"dictator:empty"}
summon vindicator -7.5 135 25.5 {NoAI:1b,DeathLootTable:"dictator:empty"}
summon wolf -7 135 21.5 {NoAI:1b,DeathLootTable:"dictator:empty"}
summon vindicator -3.5 135 17.5 {NoAI:1b,DeathLootTable:"dictator:empty"}

scoreboard players add @a[team=assassin,tag=assassinwinner] score 20
scoreboard players add @a[team=noble] score 20

schedule function dictator:services/aboutgameend/5thdaytime 20s