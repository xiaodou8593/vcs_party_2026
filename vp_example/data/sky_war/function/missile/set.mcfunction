#sky_war:missile/set
# sky_war:missile/_new调用

execute store result score @s target_id run data get storage sky_war:io input.target_id
execute store result score @s vx run data get storage sky_war:io input.velocity[0] 10000
execute store result score @s vy run data get storage sky_war:io input.velocity[1] 10000
execute store result score @s vz run data get storage sky_war:io input.velocity[2] 10000