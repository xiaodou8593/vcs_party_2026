## 处理输入
#data remove storage _ import.time
#data remove storage _ import.times

$data modify storage vdc:clo order[{timeslot:[$(time)]}].mission[$(mod)] append from storage _ import
execute if score clo.log setting matches 1 run data modify storage vdc:clo log.order prepend from storage _ import
#data remove storage _ import

function _clo:order/clock/pull with storage :