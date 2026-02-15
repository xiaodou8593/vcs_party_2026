scoreboard players operation #randX calc.dah += #x calc.dah
scoreboard players operation #randY calc.dah += #y calc.dah
scoreboard players operation #randZ calc.dah += #z calc.dah

execute store result storage dah: Motion[0] double 0.001 run scoreboard players get #randX calc.dah
execute store result storage dah: Motion[1] double 0.001 run scoreboard players get #randY calc.dah
execute store result storage dah: Motion[2] double 0.001 run scoreboard players get #randZ calc.dah
data modify entity @s Motion set from storage dah: Motion
execute store result entity @s Air short 1 run scoreboard players get #time calc.dah
function spleef:death/snowball