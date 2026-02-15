#spleef.dah:watch_build
# spleef.dah:_build_async_start调用

function spleef.dah:_get_tp_points
data modify entity @s Pos set from storage spleef.dah:io result[0]
execute at @s run tp @a[tag=vp_joiner] ~ ~48 ~

tp @s 0 0 0