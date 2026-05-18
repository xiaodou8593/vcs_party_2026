tp @a[team=crowd] -3.5 135 24.5
gamemode adventure @a[team=crowd]
execute as @a at @s run playsound minecraft:entity.villager.celebrate player @s
title @a title [{"text": "民众","color": "#8A5E06"},{"text": "获胜！","color": "white"}]
summon villager 0 135 23.5 {NoAI:1b,DeathLootTable:"dictator:empty"}
summon villager 1 135 26.5 {NoAI:1b,DeathLootTable:"dictator:empty"}
summon villager -3.5 135 26.5 {NoAI:1b,DeathLootTable:"dictator:empty"}
summon villager -7.5 135 25.5 {NoAI:1b,DeathLootTable:"dictator:empty"}
summon villager -7 135 21.5 {NoAI:1b,DeathLootTable:"dictator:empty"}
summon villager -3.5 135 17.5 {NoAI:1b,DeathLootTable:"dictator:empty"}
scoreboard players add @a[team=crowd] score 20
schedule function dictator:services/aboutgameend/5thdaytime 20s