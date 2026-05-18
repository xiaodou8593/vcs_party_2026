scoreboard players set $crowdwin boolean 0
tp @a[team=clergy] -3.5 135 24.5
gamemode adventure @a[team=clergy]
execute as @a at @s run playsound minecraft:entity.iron_golem.repair player @s
title @a title [{"text": "神职者","color": "green"},{"text": "获胜！","color": "white"}]
summon iron_golem 1 135 26.5 {NoAI:1b,DeathLootTable:"dictator:empty"}
summon iron_golem -7.5 135 25.5 {NoAI:1b,DeathLootTable:"dictator:empty"}
summon iron_golem -3.5 135 17.5 {NoAI:1b,DeathLootTable:"dictator:empty"}
scoreboard players add @a[team=clergy] score 20
schedule function dictator:services/aboutgameend/5thdaytime 20s