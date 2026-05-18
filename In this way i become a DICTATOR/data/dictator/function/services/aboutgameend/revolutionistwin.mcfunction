scoreboard players set $crowdwin boolean 0
tp @a[team=revolutionist] -3.5 135 24.5
gamemode adventure @a[team=revolutionist]
execute as @a at @s run playsound minecraft:entity.chicken.death player @s
title @a title [{"text": "革命家","color": "gold"},{"text": "获胜！","color": "white"}]
summon chicken 0 135 23.5 {NoAI:1b}
summon chicken 1 135 26.5 {NoAI:1b}
summon chicken -3.5 135 26.5 {NoAI:1b}
summon chicken -7.5 135 25.5 {NoAI:1b}
summon chicken -7 135 21.5 {NoAI:1b}
summon chicken -3.5 135 17.5 {NoAI:1b}
scoreboard players add @a[team=revolutionist] score 20
schedule function dictator:services/aboutgameend/5thdaytime 20s