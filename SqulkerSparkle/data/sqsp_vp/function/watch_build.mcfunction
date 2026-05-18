#sqsp_vp:watch_build
# sqsp_vp:_build_async_start调用

function sqsp_vp:_get_tp_points
data modify entity @s Pos set from storage sqsp_vp:io result[0]
execute at @s run tp @a[tag=vp_joiner] ~ ~48 ~

tp @s 0 0 0