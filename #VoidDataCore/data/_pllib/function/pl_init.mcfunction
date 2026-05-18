## 数据录入
data modify storage _ _ set value {data:{},buffer:{}}
    #
    execute store result storage _ _.uid int 1 run scoreboard players get @s uid
    item replace entity 0-0-0-0-3 contents with player_head
    item modify entity 0-0-0-0-3 contents _pllib:name
    data modify storage _ _.name set from entity 0-0-0-0-3 item.components."minecraft:profile".name
    execute store result storage _ _.time_stamp int 1 run time query gametime
    data modify storage _ _.uuid.array set from entity @s UUID
    function vdc:_tsc_uuid
## 入库
execute store result storage _ uid int 1 run scoreboard players get @s uid
function _pllib:pl_init_ with storage _
scoreboard players set @s _pllib.tag 1

#say iiiiinit