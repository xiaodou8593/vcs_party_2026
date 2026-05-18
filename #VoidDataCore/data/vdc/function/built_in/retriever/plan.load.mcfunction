##
forceload add ~ ~ ~ ~
data modify storage vdc:sys loadchunk append value {}
execute store result storage vdc:sys loadchunk[-1].x1 int 1 store result storage vdc:sys loadchunk[-1].x2 int 1 run data get entity @s Pos[0]
execute store result storage vdc:sys loadchunk[-1].z1 int 1 store result storage vdc:sys loadchunk[-1].z2 int 1 run data get entity @s Pos[2]