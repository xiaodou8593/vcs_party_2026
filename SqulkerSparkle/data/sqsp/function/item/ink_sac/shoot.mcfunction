# 执行者：使用物品的玩家
execute store result storage _ rx double 1 run data get entity @s Rotation[0]
execute store result storage _ ry double 1 run data get entity @s Rotation[1]
execute positioned 0. 0. 0. rotated as @s positioned ^ ^ ^1 run tp 0001ddc5-0000-0002-0000-000300000001 ~ ~ ~

execute store result storage _ mx double 0.001 run data get entity 0001ddc5-0000-0002-0000-000300000001 Pos[0] 10000
execute store result storage _ my double 0.001 run data get entity 0001ddc5-0000-0002-0000-000300000001 Pos[1] 10000
execute store result storage _ mz double 0.001 run data get entity 0001ddc5-0000-0002-0000-000300000001 Pos[2] 10000
data modify storage _ Owner set from entity @s UUID
function sqsp:item/ink_sac/p/shoot with storage _