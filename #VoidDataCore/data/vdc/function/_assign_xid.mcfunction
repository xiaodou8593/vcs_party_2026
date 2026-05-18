execute store result score sign _ run random value 0..1
execute store result score @s xid run random value 1..2147483647
execute if score sign _ matches 1 run scoreboard players operation @s xid *= -1 num
