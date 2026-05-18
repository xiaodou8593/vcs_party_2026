execute store result score nv1 _ run data get entity @s data.normal_vec[1] 100
    execute if score nv1 _ matches ..-4000 run return run data modify entity @s data.body_facing set value up
    execute if score nv1 _ matches 4000.. run return run data modify entity @s data.body_facing set value down

execute store result score nv0 _ run data get entity @s data.normal_vec[0] 100
    execute if score nv0 _ matches -500..500 run return run data modify entity @s data.body_facing set value south
    execute if score nv0 _ matches 8500..9500 run return run data modify entity @s data.body_facing set value west
    execute if score nv0 _ matches 17500..18000 run return run data modify entity @s data.body_facing set value north
    execute if score nv0 _ matches -18000..-17500 run return run data modify entity @s data.body_facing set value north
    execute if score nv0 _ matches -9500..-8500 run return run data modify entity @s data.body_facing set value east