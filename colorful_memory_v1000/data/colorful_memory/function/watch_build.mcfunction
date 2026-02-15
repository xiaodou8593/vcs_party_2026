#colorful_memory:watch_build
# colorful_memory:_build_async_start调用

function colorful_memory:_get_tp_points
data modify entity @s Pos set from storage colorful_memory:io result[0]
execute at @s run tp @a[tag=vp_joiner] ~ ~48 ~

tp @s 0 0 0