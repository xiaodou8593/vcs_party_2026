$execute positioned 0. 0. 0. rotated ~$(rx) ~$(ry) positioned ^ ^ ^1 run tp 0001ddc5-0000-0002-0000-000300000001 ~ ~ ~


execute store result storage _ mx double 0.0001 run data get entity 0001ddc5-0000-0002-0000-000300000001 Pos[0] 10000
execute store result storage _ my double 0.0001 run data get entity 0001ddc5-0000-0002-0000-000300000001 Pos[1] 10000
execute store result storage _ mz double 0.0001 run data get entity 0001ddc5-0000-0002-0000-000300000001 Pos[2] 10000
function sqsp:projectile/p/splash_droplet.summon with storage _