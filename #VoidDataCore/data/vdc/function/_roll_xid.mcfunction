execute store result score sign _ run random value 0..1
execute store result score xid _ run random value 1..2147483647
execute if score sign _ matches 1 run scoreboard players operation xid _ *= -1 num
