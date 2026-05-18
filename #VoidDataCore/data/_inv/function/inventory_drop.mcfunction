#初始化
$data modify storage vdc:inv 0 set from storage vdc:pllib 0[{uid:$(uid)}].Inv[0]
#背包
$execute unless score @s inv.part.backpack matches 0 if data storage vdc:pllib 0[{uid:$(uid)}].Inv[0].Backpack[0] run function _inv:drop0_backpack
#快捷栏
$execute unless score @s inv.part.hotbar matches 0 if data storage vdc:pllib 0[{uid:$(uid)}].Inv[0].Hotbar[0] run function _inv:drop0_hotbar
#其他包的调用
function #_inv:drop

$data modify storage vdc:pllib 0[{uid:$(uid)}].Inv[0] set from storage vdc:inv 0