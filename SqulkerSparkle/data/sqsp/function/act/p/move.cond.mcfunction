
execute unless block ~ ~ ~ #sqsp:non_solid run return 1
execute as @e[tag=!avatar,type=!player,distance=..10,dx=0,dy=0,dz=0] positioned ~-0.99999 ~-0.99999 ~-0.99999 if entity @s[dx=0,dy=0,dz=0] run return 1
