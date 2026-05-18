$data modify storage vdc:inv 0 set from storage vdc:pllib 0[{uid:$(uid)}].Inv[0]
function _inv:sort

data modify storage vdc:inv 0.Hotbar set value []
data modify storage vdc:inv 0.Hotbar set from storage vdc:inv 1.Hotbar

$data modify storage vdc:pllib 0[{uid:$(uid)}].Inv[0] set from storage vdc:inv 0