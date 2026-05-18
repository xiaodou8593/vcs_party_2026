# @s
# ? uid -> vp_player_id 
tag @s add sqsp_player
### 调试用
#execute at @s as @e[tag=avatar] if score @s avatar_id = @p uid run kill @s
#attribute @s scale modifier remove sqsp-init

## 玩家初始化
# uid
execute unless score @s uid matches -2147483648..2147483647 run function sqsp:uid_reg
# 碰撞箱尺寸（视线坐高 0.5m
attribute @s scale modifier add sqsp-init -0.50980392156862745098039215686275 add_multiplied_total
# 选色
# 插入上下文 +context：sto(_,color)
function sqsp:team/_draw
# 进度
advancement revoke @s from sqsp:root
advancement grant @s only sqsp:root
advancement grant @s only sqsp:guide/move
# 物品
clear @s
item replace entity @s hotbar.4 with ink_sac[use_cooldown={seconds:0.25},\
                    consumable={animation:"toot_horn",consume_seconds:0.1,sound:"minecraft:item.ink_sac.use"},\
                    custom_data={id:"sqsp:ink_sac",use:{cmd:"function sqsp:item/ink_sac/shoot"}}] 3


## 生成化身
summon item_display ~ ~ ~ {Tags:["sys","sqsp","avatar","avatar.root","new"],Passengers:[{id:slime,Tags:["sys","sqsp","avatar","avatar.part","hitbox","new"],Glowing:1b,Silent:1b,NoAI:1b,active_effects:[{id:invisibility,duration:-1,show_particles:false},{id:"instant_health",amplifier:28,show_particles:false,duration:-1}],DeathLootTable:"",attributes:[{id:"max_health",base:1000},{id:"scale",base:2}],Health:1000}]}
    data modify entity @n[type=item_display,distance=0..,tag=new] data.color set from storage _ color
ride @s mount @n[type=item_display,distance=0..,tag=new]
scoreboard players operation @e[tag=avatar,distance=0..,tag=new] avatar_id = @s uid
execute at @s on vehicle run rotate @s ~ ~

execute as @e[tag=new] run function sqsp:team/p/draw.team with storage _
#
tag @e remove new

## 随机传送
execute store result storage _ rx double 0.001 run function sqsp:p/macro_random {min:-180000,max:180000}
execute store result storage _ ry double 0.001 run function sqsp:p/macro_random {min:-90,max:90}
    function sqsp:mod-flow/p/start.move.rotate with storage _
execute rotated as @s at 0001ddc5-0000-0002-0000-000300000000 positioned ~ ~8 ~ run function sqsp:act/move