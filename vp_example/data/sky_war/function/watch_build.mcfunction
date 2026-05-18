#sky_war:watch_build
# sky_war:_build_async_start调用

function sky_war:_get_tp_points
data modify entity @s Pos set from storage sky_war:io result[0]
execute at @s run tp @a[tag=vp_joiner] ~ ~48 ~

tp @s 0 0 0