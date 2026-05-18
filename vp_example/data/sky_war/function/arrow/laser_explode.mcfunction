#sky_war:arrow/laser_explode
# sky_war:arrow/laser_rider调用

summon minecraft:lightning_bolt ~ ~ ~
execute at @s[scores={sw_team=0}] at @a[tag=vp_gamer,distance=..8,scores={sw_team=1}] run summon minecraft:lightning_bolt ~ ~ ~
execute at @s[scores={sw_team=1}] at @a[tag=vp_gamer,distance=..8,scores={sw_team=0}] run summon minecraft:lightning_bolt ~ ~ ~