data merge storage _ {rxr:60000,ryr:60000}
scoreboard players set count _ 12

data modify storage _ Vec3 set from entity @s Motion
execute store result storage _ ox double 0.001 run data get storage _ Vec3[0] 100
execute store result storage _ oy double 0.001 run data get storage _ Vec3[1] 100
execute store result storage _ oz double 0.001 run data get storage _ Vec3[2] 100
    function sqsp:projectile/ink_sac/p/arrow.shot_hit with storage _
    data modify storage _ owner set from entity @s Owner
    execute rotated as @s positioned ^ ^ ^-2 run function sqsp:projectile/splash_droplet with storage _
    execute rotated as @s positioned ^ ^ ^-2 run function sqsp:projectile/p/splash_droplet {rx:0,ry:0}

kill @s