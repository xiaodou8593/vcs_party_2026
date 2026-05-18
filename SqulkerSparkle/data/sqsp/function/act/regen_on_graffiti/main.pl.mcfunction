execute on vehicle run data modify storage _ this set from entity @s data
function sqsp:act/regen_on_graffiti/main.pl._ with storage _ this

execute on vehicle on passengers if entity @s[tag=hitbox] at @s if block ^ ^ ^-1 packed_ice on vehicle on passengers if entity @s[type=player] run advancement grant @s only sqsp:guide/cold
execute on vehicle on passengers if entity @s[tag=hitbox] at @s if block ^ ^ ^-1 packed_ice on vehicle on passengers if entity @s[type=player] run damage @s 1 freeze