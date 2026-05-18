#sky_war:missile/set_operation
# sky_war:missile/_new调用

tp @s ~ ~ ~
tag @s add sw_missile
data modify entity @s LifeTime set value 100

data modify entity @s Motion set from storage sky_war:io input.velocity