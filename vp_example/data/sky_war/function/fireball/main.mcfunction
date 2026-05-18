#sky_war:fireball/main
# sky_war:fireball/tick调用
# 实体对象主程序

execute store result storage math:io xyz[0] double 0.0001 run scoreboard players get @s vx
execute store result storage math:io xyz[1] double 0.0001 run scoreboard players get @s vy
execute store result storage math:io xyz[2] double 0.0001 run scoreboard players get @s vz
data modify entity @s Motion set from storage math:io xyz