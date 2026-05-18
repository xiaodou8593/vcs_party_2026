# {bp:"backpack", hb:"hotbar", eq:"equip", ed:"ender"}
## 获取参数
execute store result storage _ id int 1 run scoreboard players get @s inv.combo
function _inv:m.fetch_combination with storage _
execute store result storage _ combination.uid int 1 run scoreboard players get @s uid
    #data modify storage _ bp set from storage _ combination.backpack
    #data modify storage _ hb set from storage _ combination.hotbar
    #data modify storage _ eq set from storage _ combination.equip
    #data modify storage _ ed set from storage _ combination.ender

function _inv:load/m.backpack with storage _ combination
function _inv:load/m.hotbar with storage _ combination
function _inv:load/m.equip with storage _ combination
function _inv:load/m.ender with storage _ combination