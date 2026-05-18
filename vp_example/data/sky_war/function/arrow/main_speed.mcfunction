#sky_war:arrow/main_speed
# sky_war:arrow/main调用

execute store result storage math:io xyz[0] double 0.0001 run scoreboard players get @s vx
execute store result storage math:io xyz[1] double 0.0001 run scoreboard players remove @s vy 200
execute store result storage math:io xyz[2] double 0.0001 run scoreboard players get @s vz
data modify entity @s Motion set from storage math:io xyz
execute if entity @s[tag=flame] at @s run particle minecraft:flame ~ ~ ~ 0.0 0.0 0.0 0.0 1 force @a
execute at @s[tag=laser,scores={sw_team=0}] if entity @a[tag=vp_gamer,distance=..8,scores={sw_team=1}] run kill @s
execute at @s[tag=laser,scores={sw_team=1}] if entity @a[tag=vp_gamer,distance=..8,scores={sw_team=0}] run kill @s