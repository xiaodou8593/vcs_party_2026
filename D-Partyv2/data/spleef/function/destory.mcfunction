kill @e[type=marker,tag=dah.sple.root]
kill @e[type=marker,tag=splf.marker.snowball_rider]
kill @e[type=marker,tag=splf.sound]
kill @e[type=snowball,tag=splf.proc]
execute if score #pre.tiles_drop calc.dah matches 1.. run gamerule doTileDrops true
execute if score #pre.fall_dmg calc.dah matches 1.. run gamerule fallDamage true
clear @a[tag=vp_gamer]

tag @a remove dah.sple.died
scoreboard objectives remove calc.dah
scoreboard objectives remove spef.snow_mined