execute store result score count#0 _ run data get storage _ __[0].cursor.id
execute store result score count#1 _ run data get storage _ __[1].cursor.id
    #
    scoreboard players operation count#1 _ -= count#0 _
    execute if score count#1 _ matches 0 run tag @s add _inv.trace.put.dump 