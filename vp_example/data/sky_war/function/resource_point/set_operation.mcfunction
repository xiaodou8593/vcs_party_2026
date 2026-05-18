#sky_war:resource_point/set_operation
# sky_war:resource_point/_new调用

execute at @s align xyz run tp @s ~0.5 ~ ~0.5
execute at @s run function sky_war:resource_point/place_base with storage sky_war:io input
execute at @s run setblock ~ ~ ~ light
execute store result score @s vp_modular run random value 0..9
tag @s add vp_instance