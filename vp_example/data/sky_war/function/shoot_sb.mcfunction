#sky_war:shoot_sb
# sky_war:iter_player调用

kill @e[type=snowball,limit=1,sort=nearest]
data modify storage sky_war:io input set value {velocity:[0.0d,0.0d,0.0d],killtime:250}
#execute positioned 0.0 0.0 0.0 run tp 0-0-0-0-0 ^ ^ ^2.5
data modify entity 0-0-0-0-0 Pos set from entity @s Motion
execute as 0-0-0-0-0 positioned as @s run tp @s ^ ^ ^2.5
data modify storage sky_war:io input.velocity set from entity 0-0-0-0-0 Pos
execute positioned ^ ^ ^1.5 run function sky_war:fireball/_new