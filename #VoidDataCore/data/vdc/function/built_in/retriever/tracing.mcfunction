data modify storage _ Pos set from entity @s Pos
execute store result score @s vdc.rtvr.pos.x run data get storage _ Pos[0]
execute store result score @s vdc.rtvr.pos.y run data get storage _ Pos[1]
execute store result score @s vdc.rtvr.pos.z run data get storage _ Pos[2]
execute if entity @s[tag=vdc.monit.force] run function vdc:built_in/retriever/tracing.force