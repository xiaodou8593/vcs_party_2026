tag @s add splf.proc
tag @s add __splf.proc
execute summon marker run function spleef:death/snowball_rider
tag @s remove __splf.proc

execute unless score #time calc.dah matches 900.. run return fail
execute if score #child_snowball calc.dah matches 1 run return fail
scoreboard players set #child_snowball calc.dah 1

summon marker ~ ~ ~ {Tags:["splf.sound"]}

execute store result score #x calc.dah run data get entity @s Motion[0] 1000
execute store result score #y calc.dah run data get entity @s Motion[1] 1000
execute store result score #z calc.dah run data get entity @s Motion[2] 1000
data modify storage dah: Motion set value [0.0d,0.0d,0.0d]

execute store result score #randX calc.dah run random value -80..80
execute store result score #randY calc.dah run random value -80..80
execute store result score #randZ calc.dah run random value -80..80
execute summon snowball run function spleef:death/child_snowball

execute store result score #randX calc.dah run random value -80..80
execute store result score #randY calc.dah run random value -80..80
execute store result score #randZ calc.dah run random value -80..80
execute summon snowball run function spleef:death/child_snowball

execute store result score #randX calc.dah run random value -80..80
execute store result score #randY calc.dah run random value -80..80
execute store result score #randZ calc.dah run random value -80..80
execute summon snowball run function spleef:death/child_snowball

scoreboard players set #child_snowball calc.dah 0