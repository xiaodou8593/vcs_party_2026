#vp_hunger:items/powder_rod/get_bobber
# vp_hunger:items/powder_rod/main调用

# 副手必须持有火药
execute unless data storage vp_core:io equ.offhand{id:"minecraft:gunpowder"} run return fail
# 将最近的浮漂识别为自己的
execute at @s positioned ~ ~1.0 ~ run data modify storage vp_hunger:io bobber_uuid set from entity @e[type=minecraft:fishing_bobber,limit=1,sort=nearest] UUID
# 下一次爆炸时间
scoreboard players operation next_clock int = vp_clock int
scoreboard players add next_clock int 35

# 点燃音效
execute at @s run playsound minecraft:entity.creeper.primed player @s ~ ~ ~ 1.0 1.5

# 储存已经修改的钓竿临时对象
function vp_hunger:items/powder_rod/_store