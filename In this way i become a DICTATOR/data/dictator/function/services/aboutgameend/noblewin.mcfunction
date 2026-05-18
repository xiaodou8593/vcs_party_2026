scoreboard players set $crowdwin boolean 0
tp @a[team=noble] -3.5 135 24.5
gamemode adventure @a[team=noble]
execute as @a at @s run playsound minecraft:entity.vindicator.ambient player @s
title @a title [{"text": "贵族","color": "aqua"},{"text": "获胜！","color": "white"}]
summon vindicator 1 135 26.5 {NoAI:1b,DeathLootTable:"dictator:empty"}
summon vindicator -7.5 135 25.5 {NoAI:1b,DeathLootTable:"dictator:empty"}
summon vindicator -3.5 135 17.5 {NoAI:1b,DeathLootTable:"dictator:empty"}
scoreboard players add @a[team=noble] score 20
schedule function dictator:services/aboutgameend/5thdaytime 20s