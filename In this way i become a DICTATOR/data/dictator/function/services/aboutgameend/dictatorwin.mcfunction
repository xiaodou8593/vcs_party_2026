scoreboard players set $crowdwin boolean 0
tp @a[team=jester] -3.5 135 24.5
gamemode adventure @a[team=dictator,tag=dictatorwinner]
gamemode adventure @a[team=jester]
execute as @a at @s run playsound minecraft:entity.ender_dragon.death player @s
execute as @a at @s run playsound minecraft:entity.enderman.ambient player @a
title @a title [{"text":"独裁者","color": "dark_purple"},{"text": "、","color": "white"},{"text": "弄臣","color": "#ff00ea"},{"text": "获胜！","color": "white"}]
summon ender_dragon -3.5 149.5 31.5 {NoAI:1b,DeathLootTable:"dictator:empty"}
summon enderman 1 135 26.5 {NoAI:1b,DeathLootTable:"dictator:empty"}
summon enderman -3.5 135 26.5 {NoAI:1b,DeathLootTable:"dictator:empty"}
summon enderman -7.5 135 25.5 {NoAI:1b,DeathLootTable:"dictator:empty"}
summon enderman -7 135 21.5 {NoAI:1b,DeathLootTable:"dictator:empty"}
summon enderman -3.5 135 17.5 {NoAI:1b,DeathLootTable:"dictator:empty"}
scoreboard players add @a[team=dictator,tag=dictatorwinner] score 20
scoreboard players add @a[team=jester] score 20
schedule function dictator:services/aboutgameend/5thdaytime 20s