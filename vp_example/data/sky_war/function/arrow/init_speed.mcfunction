#sky_war:arrow/init_speed
# sky_war:arrow/init调用

data modify storage math:io xyz set from entity @s Motion
execute store result score @s vx run data get storage math:io xyz[0] 10000
execute store result score @s vy run data get storage math:io xyz[1] 10000
execute store result score @s vz run data get storage math:io xyz[2] 10000

data modify storage sky_war:io temp_item set from entity @s weapon
execute if data storage sky_war:io temp_item.components."minecraft:custom_name"{text:"火焰弓"} run tag @s add flame
execute if data storage sky_war:io temp_item.components."minecraft:custom_name"{text:"镭射弓"} run function sky_war:arrow/laser_rider

tag @s add sw_arrow