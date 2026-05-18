execute as @a at @s run playsound entity.wolf.death player @s
execute as @a at @s run playsound minecraft:entity.vindicator.death player @s
execute as @a at @s run playsound minecraft:entity.iron_golem.death player @s
execute as @a at @s run playsound minecraft:entity.chicken.death player @s
execute as @a at @s run playsound minecraft:entity.ender_dragon.growl player @s
execute as @a at @s run playsound minecraft:entity.enderman.death player @s
execute as @a at @s run playsound minecraft:entity.villager.trade player @s
title @a title [{"text": "无人获胜！","color": "white"}]
title @a subtitle [{"text": "真是可笑~","color": "gray","italic": true,"strikethrough": true}]
schedule function dictator:services/aboutgameend/5thdaytime 20s