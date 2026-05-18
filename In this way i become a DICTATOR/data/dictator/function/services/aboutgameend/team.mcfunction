#CMD4440001:dictator  CMD4440002:jester  CMD4440003:revolutionist  CMD4440004:noble  CMD4440005:assassin  CMD4440006:clergy  CMD4440007:crowd  CMD4440008:vote  CMD4440009:abstain
execute as @a run scoreboard players operation @s vote_display = @s vote
#最后检测一次人数
execute store result score $population int run team list ingame
scoreboard players operation $population_constant int = $population int
execute as @a[tag=!punished] if data entity @s Inventory[].components."minecraft:custom_data"{cardtype:1} run team join dictator @s
execute as @a[tag=!punished] if data entity @s Inventory[].components."minecraft:custom_data"{cardtype:2} run team join jester @s
execute as @a[tag=!punished] if data entity @s Inventory[].components."minecraft:custom_data"{cardtype:3} run team join revolutionist @s
execute as @a[tag=!punished] if data entity @s Inventory[].components."minecraft:custom_data"{cardtype:4} run team join noble @s
execute as @a[tag=!punished] if data entity @s Inventory[].components."minecraft:custom_data"{cardtype:5} run team join assassin @s
execute as @a[tag=!punished] if data entity @s Inventory[].components."minecraft:custom_data"{cardtype:6} run team join clergy @s
execute as @a[tag=!punished] if data entity @s Inventory[].components."minecraft:custom_data"{cardtype:7} run team join crowd @s
function dictator:services/aboutgameend/rank