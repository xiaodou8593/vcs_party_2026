
## 获取参数
execute store result storage _ uid int 1 run scoreboard players get @s uid
execute store result storage _ id int 1 run scoreboard players get @s inv.part.backpack
function _inv:m.query_keyname with storage _
    data modify storage _ bp set from storage _ keyname.backpack

function _inv:save/m.backpack with storage _
