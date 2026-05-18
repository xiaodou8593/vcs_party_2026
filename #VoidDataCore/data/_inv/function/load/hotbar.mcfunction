
## 获取参数
execute store result storage _ uid int 1 run scoreboard players get @s uid
execute store result storage _ id int 1 run scoreboard players get @s inv.part.hotbar
function _inv:m.query_keyname with storage _
    data modify storage _ hb set from storage _ keyname.hotbar

function _inv:load/m.hotbar with storage _