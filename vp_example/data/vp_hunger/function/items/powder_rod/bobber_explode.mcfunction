#vp_hunger:items/powder_rod/bobber_explode
# vp_hunger:items/powder_rod/render_bobber调用

tag @e[tag=result] remove result
summon minecraft:creeper ~ ~512 ~ {Fuse:0,ExplosionRadius:2,Tags:["result"],CustomName:{"text":"火药钓竿","color":"dark_red"}}
tp @e[tag=result,limit=1] ~ ~ ~

# 扣除副手火药
execute store result score temp_cnt int run data get storage vp_core:io equ.offhand.count
execute store result storage vp_core:io equ.offhand.count byte 1 run scoreboard players remove temp_cnt int 1
data modify entity 0-0-0-0-2 item set from storage vp_core:io equ.offhand
execute if score temp_cnt int matches ..0 run data remove entity 0-0-0-0-2 item
item replace entity @a[tag=tmp,limit=1] weapon.offhand from entity 0-0-0-0-2 container.0

scoreboard players operation next_clock int = vp_clock int
# 储存已经修改的钓竿临时对象
execute as @a[tag=tmp,limit=1] run function vp_hunger:items/powder_rod/_store

# 清理浮漂
kill @s