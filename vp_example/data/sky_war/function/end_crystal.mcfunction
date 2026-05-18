#sky_war:end_crystal
# sky_war:iter_player调用

playsound minecraft:entity.enderman.teleport player @a[distance=..5,tag=vp_gamer] ~ ~ ~ 100.0 1.5

# 世界实体访问出生点
data modify entity @e[tag=math_marker,limit=1] Pos set from storage vp_core:io field_center
execute as @a[distance=..5,team=red,tag=vp_gamer] at @e[tag=math_marker,limit=1] \
	positioned ~116.0 ~320.0 ~49.5 run tp @s ~ ~ ~
execute as @a[distance=..5,team=blue,tag=vp_gamer] at @e[tag=math_marker,limit=1] \
	positioned ~-38.0 ~320.0 ~50.5 run tp @s ~ ~ ~
tp @e[tag=math_marker,limit=1] 0 0 0

kill @s