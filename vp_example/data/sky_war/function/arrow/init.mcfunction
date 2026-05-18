#sky_war:arrow/init
# sky_war:main调用

scoreboard players set @s killtime 100
execute if entity @s[type=arrow] run function sky_war:arrow/init_speed
execute if entity @s[type=spectral_arrow] run function sky_war:arrow/angel_rider
tag @s add sw_inited