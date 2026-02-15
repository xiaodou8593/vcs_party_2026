execute if score rule.pvp calc.dah matches 1.. run gamerule pvp true
execute if score rule.tiles_drop calc.dah matches 1.. run gamerule doTileDrops true
execute if score rule.advance_time calc.dah matches 1.. run gamerule doDaylightCycle true

scoreboard objectives remove calc.dah
kill @e[type=marker,tag=d.artist]
execute as @e[type=item] if items entity @s contents #standd:valid[custom_data~{d_artist:1}] run kill
tag @a remove d.artist.died
time set day