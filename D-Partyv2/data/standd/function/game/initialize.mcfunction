tag @a remove d.artist.died
kill @e[type=marker,tag=d.artist]
scoreboard objectives add calc.dah dummy

execute store result score rule.pvp calc.dah run gamerule pvp
gamerule pvp false
execute store result score rule.tiles_drop calc.dah run gamerule doTileDrops
gamerule doTileDrops false
execute store result score rule.advance_time calc.dah run gamerule doDaylightCycle
gamerule doDaylightCycle false

scoreboard players set #player_left calc.dah 2
function standd:game/consts
execute store result score TOTAL_PLAYER calc.dah if entity @a[tag=vp_gamer]

data modify storage dah: pos set value {x:0.0d,y:0.0d,z:0.0d}
data modify storage dah: pos.x set from storage dah: location[1][0]
data modify storage dah: pos.y set from storage dah: location[1][1]
data modify storage dah: pos.z set from storage dah: location[1][2]

function standd:game/build/marker/__position with storage dah: pos

execute at @e[type=marker,tag=d.artist.ROOT] positioned ~24 ~4 ~24 run tp @a ~ ~ ~
gamemode adventure @a[tag=vp_gamer]
time set midnight