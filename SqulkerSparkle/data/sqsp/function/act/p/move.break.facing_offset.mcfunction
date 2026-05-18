execute rotated as 0001ddc5-0000-0002-0000-000300000001 if data entity @s data{body_facing:"up"} align y positioned ~ ~ ~ run tp @s ^ ^ ^ ~ ~
#execute rotated as 0001ddc5-0000-0002-0000-000300000001 if data entity @s data{body_facing:"up"} align y positioned ~ ~ ~ run say 下移
#              同步朝向              朝向（如果之后要做斜向的移动方块需要重写） 偏移                 
execute rotated as 0001ddc5-0000-0002-0000-000300000001 if data entity @s data{body_facing:"down"} align y positioned ~ ~ ~ run tp @s ^ ^ ^ ~ ~
#execute rotated as 0001ddc5-0000-0002-0000-000300000001 if data entity @s data{body_facing:"down"} align y positioned ~ ~ ~ run say 上移
execute rotated as 0001ddc5-0000-0002-0000-000300000001 if data entity @s data{body_facing:"south"} align z positioned ~ ~-0.5 ~0.5 run tp @s ^ ^ ^ ~ ~
#execute rotated as 0001ddc5-0000-0002-0000-000300000001 if data entity @s data{body_facing:"south"} align y positioned ~ ~ ~ run say 北移
execute rotated as 0001ddc5-0000-0002-0000-000300000001 if data entity @s data{body_facing:"west"} align x positioned ~0.5 ~-0.5 ~ run tp @s ^ ^ ^ ~ ~
#execute rotated as 0001ddc5-0000-0002-0000-000300000001 if data entity @s data{body_facing:"west"} align y positioned ~ ~ ~ run say 东移
execute rotated as 0001ddc5-0000-0002-0000-000300000001 if data entity @s data{body_facing:"north"} align z positioned ~ ~-0.5 ~0.5 run tp @s ^ ^ ^ ~ ~
#execute rotated as 0001ddc5-0000-0002-0000-000300000001 if data entity @s data{body_facing:"north"} align y positioned ~ ~ ~ run say 南移
execute rotated as 0001ddc5-0000-0002-0000-000300000001 if data entity @s data{body_facing:"east"} align x positioned ~0.5 ~-0.5 ~ run tp @s ^ ^ ^ ~ ~
#execute rotated as 0001ddc5-0000-0002-0000-000300000001 if data entity @s data{body_facing:"east"} align y positioned ~ ~ ~ run say 西移
# 斜向上走会有问题

#execute align xyz positioned ~0.5 ~ ~0.5 run tp @s ^ ^ ^ ~ ~