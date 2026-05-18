## 存储信息
function _inv:trace/sort
$data modify storage vdc:pllib 0[{uid:$(uid)}].buffer.Inv.Record prepend from storage _ _
## 删去过旧信息
$execute store result score _ _ if data storage vdc:pllib 0[{uid:$(uid)}].buffer.Inv.Record[]
$execute if score _ _ > inv.tracer.history setting run data remove storage vdc:pllib 0[{uid:$(uid)}].buffer.Inv.Record[-1]