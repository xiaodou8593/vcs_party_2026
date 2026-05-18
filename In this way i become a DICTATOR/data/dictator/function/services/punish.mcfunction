tellraw @a [{"text": "<"},{"selector":"@s"},{"text": "> "},{"text": "我因为多次违反规则，现正式宣布被系统强制退赛！"}]
summon lightning_bolt ~ ~-2 ~
team leave @s
gamemode spectator @s
clear @s
tag @s add punished
scoreboard players set @s punishment 0