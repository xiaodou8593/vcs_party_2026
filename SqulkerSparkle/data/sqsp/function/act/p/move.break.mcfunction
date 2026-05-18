# @s = avatar
execute positioned ^ ^ ^-0.05 align xyz run tp ~ ~ ~
execute align xyz run tp 0001ddc5-0000-0002-0000-000300000001 ~ ~ ~ facing entity @s feet

# 判定朝向
data modify storage _ Rotation set from entity 0001ddc5-0000-0002-0000-000300000001 Rotation
        #tellraw @a {nbt:Rotation,entity:"0001ddc5-0000-0002-0000-000300000001"}
data modify entity @s data.normal_vec set from storage _ Rotation
        #tellraw @a {nbt:Rotation,entity:"0001ddc5-0000-0002-0000-000300000001"}
#execute on passengers run say a
        #tellraw @a {nbt:Rotation,entity:"@n[type=slime]"}
    function sqsp:act/p/move.break.set_n_vec

#execute rotated as 0001ddc5-0000-0002-0000-000300000001 positioned ^ ^ ^0.5 positioned ~ ~0.10125 ~ run tp @s ^ ^ ^ ~ ~
    execute positioned ^ ^ ^-0.2 run function sqsp:act/p/move.break.facing_offset
execute on passengers run data modify entity @s Rotation set from storage _ Rotation
#execute rotated as 0001ddc5-0000-0002-0000-000300000001 run rotate @p ~0. ~0.
    #say break
# 对齐网格
#execute positioned ^ ^ ^-0.2 align xyz positioned ~0.5 ~ ~0.5 run tp @s ^ ^ ^ ~ ~

execute on passengers if entity @s[type=player] run scoreboard players set @s sqsp.move_cd 20

playsound entity.player.teleport player @a ~ ~ ~