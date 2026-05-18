data modify storage _ uuidint set from entity @s UUID
execute store result score @s uuid0 run data get storage _ uuidint[0]
execute store result score @s uuid1 run data get storage _ uuidint[1]
execute store result score @s uuid2 run data get storage _ uuidint[2]
execute store result score @s uuid3 run data get storage _ uuidint[3]