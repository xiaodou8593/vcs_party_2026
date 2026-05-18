data modify storage _ List set value []
say l;;
$data modify storage _ List append from storage vdc:clo order[].mission[][{args:{host:"$(name)"}}]
$data remove storage vdc:clo order[].mission[][{args:{host:"$(name)"}}]
execute if data storage _ List[0] run function _clo:order/exti.pl.leave.count_time