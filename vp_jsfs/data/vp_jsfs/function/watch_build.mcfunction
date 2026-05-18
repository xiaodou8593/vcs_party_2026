#vp_jsfs:watch_build
# vp_jsfs:_build_async_start调用

function vp_jsfs:_get_tp_points
data modify entity @s Pos set from storage vp_jsfs:io result[0]
execute at @s run tp @a[tag=vp_joiner] ~ ~48 ~

tp @s 0 0 0