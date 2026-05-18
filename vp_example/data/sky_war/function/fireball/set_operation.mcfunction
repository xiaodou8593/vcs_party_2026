#sky_war:fireball/set_operation
# sky_war:fireball/_new调用

execute store result storage math:io xyz[0] double 0.0001 run scoreboard players get vx int
execute store result storage math:io xyz[1] double 0.0001 run scoreboard players get vy int
execute store result storage math:io xyz[2] double 0.0001 run scoreboard players get vz int
data modify entity @s Motion set from storage math:io xyz