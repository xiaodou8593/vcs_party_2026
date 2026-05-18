# sto(_,combination){bp:"backpack", hb:"hotbar", eq:"equip", ed:"ender"}
## 获取参数
    #data modify storage _ bp set from storage _ combination.backpack
    #data modify storage _ hb set from storage _ combination.hotbar
    #data modify storage _ eq set from storage _ combination.equip
    #data modify storage _ ed set from storage _ combination.ender

function _inv:save/m.backpack with storage _ combination
function _inv:save/m.hotbar with storage _ combination
function _inv:save/m.equip with storage _ combination
function _inv:save/m.ender with storage _ combination