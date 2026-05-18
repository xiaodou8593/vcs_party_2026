# {bp:"backpack", hb:"hotbar", eq:"equip", ed:"ender"}
## 获取参数
function _inv:fetch_active_combo
execute store result storage _ combination.uid int 1 run scoreboard players get @s uid
    #data modify storage _ bp set from storage _ combination.backpack
    #data modify storage _ hb set from storage _ combination.hotbar
    #data modify storage _ eq set from storage _ combination.equip
    #data modify storage _ ed set from storage _ combination.ender

function _inv:load/m.all with storage _ combination
