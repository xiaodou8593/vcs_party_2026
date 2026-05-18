# {bp:"backpack", hb:"hotbar", eq:"equip", ed:"ender"}
## 获取参数
function _inv:fetch_active_combo
execute store result storage _ combination.uid int 1 run scoreboard players get @s uid


function _inv:save/m.all with storage _ combination