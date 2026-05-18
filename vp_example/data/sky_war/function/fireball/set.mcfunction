#sky_war:fireball/set
# sky_war:fireball/_new调用

execute store result score @s vx run data get storage sky_war:io input.velocity[0] 10000
execute store result score @s vy run data get storage sky_war:io input.velocity[1] 10000
execute store result score @s vz run data get storage sky_war:io input.velocity[2] 10000
execute store result score @s killtime run data get storage sky_war:io input.killtime