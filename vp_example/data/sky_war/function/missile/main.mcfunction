#sky_war:missile/main
# sky_war:missile/tick调用
# 实体对象主程序

particle minecraft:firework ~ ~ ~ 0.0 0.0 0.0 0.0 1 force @a

scoreboard players operation temp_id int = @s target_id
execute as @a[tag=vp_gamer] if score @s vp_player_id = temp_id int run tag @s add tmp
execute unless entity @a[tag=tmp,limit=1] run return fail

execute facing entity @a[tag=tmp,limit=1] eyes positioned 0.0 0.0 0.0 run tp 0-0-0-0-0 ^ ^ ^0.5
data modify storage math:io xyz set from entity 0-0-0-0-0 Pos
execute store result score temp_dx int run data get storage math:io xyz[0] 10000
execute store result score temp_dy int run data get storage math:io xyz[1] 10000
execute store result score temp_dz int run data get storage math:io xyz[2] 10000

scoreboard players operation @s vx *= 7 int
scoreboard players operation @s vy *= 7 int
scoreboard players operation @s vz *= 7 int
scoreboard players operation @s vx /= 10 int
scoreboard players operation @s vy /= 10 int
scoreboard players operation @s vz /= 10 int
execute store result storage math:io xyz[0] double 0.0001 run scoreboard players operation @s vx += temp_dx int
execute store result storage math:io xyz[1] double 0.0001 run scoreboard players operation @s vy += temp_dy int
execute store result storage math:io xyz[2] double 0.0001 run scoreboard players operation @s vz += temp_dz int
data modify entity @s Motion set from storage math:io xyz

execute if entity @a[tag=tmp,distance=..3.5] run data modify entity @s LifeTime set value 1

tag @a[tag=tmp] remove tmp