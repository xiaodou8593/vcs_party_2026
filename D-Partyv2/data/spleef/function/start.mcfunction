time set day
weather clear 500000
tag @a remove dah.sple.died
scoreboard objectives add calc.dah dummy
scoreboard objectives add spef.snow_mined mined:snow_block

scoreboard players set #player_left calc.dah 2
execute store result score #pre.tiles_drop calc.dah run gamerule doTileDrops
execute store result score #pre.fall_dmg calc.dah run gamerule fallDamage
gamerule doTileDrops false
gamerule fallDamage false

scoreboard players set $start_in calc.dah 64
kill @e[type=marker,tag=dah.sple.root]
data modify storage dah: pos set value {x:0.0d,y:0.0d,z:0.0d}
data modify storage dah: pos.x set from storage dah: location[0][0]
data modify storage dah: pos.y set from storage dah: location[0][1]
data modify storage dah: pos.z set from storage dah: location[0][2]
function spleef:init/__marker with storage dah: pos

execute store result score #min_y calc.dah run data get storage dah: pos.y
scoreboard players add #min_y calc.dah 3