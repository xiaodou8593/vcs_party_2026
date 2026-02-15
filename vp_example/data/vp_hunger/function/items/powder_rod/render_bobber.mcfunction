#vp_hunger:items/powder_rod/render_bobber
# vp_hunger:items/powder_rod/find_bobber调用

# 播放火焰粒子
particle minecraft:flame

# 检测玩家碰撞箱
scoreboard players set res int 0
#execute as @a[dx=0,dy=0,dz=0] positioned ~-0.999 ~-0.999 ~-0.999 if entity @s[dx=0,dy=0,dz=0] run scoreboard players set res int 1
# 如果计时结束直接爆炸
execute if score next_clock int = vp_clock int run scoreboard players set res int 1
execute if score res int matches 1 run function vp_hunger:items/powder_rod/bobber_explode

# 找到浮漂
scoreboard players set res int 1