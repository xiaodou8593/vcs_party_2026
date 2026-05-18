$data modify storage vdc:inv 0 set from storage vdc:pllib 0[{uid:$(uid)}].Inv[0]
function _inv:sort

data modify storage vdc:inv 0.Backpack set value []
data modify storage vdc:inv 0.Backpack set from storage vdc:inv 1.Backpack

$data modify storage vdc:pllib 0[{uid:$(uid)}].Inv[0] set from storage vdc:inv 0