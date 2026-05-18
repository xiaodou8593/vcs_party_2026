data modify storage _ List set value []
say laa
$data modify storage _ List append from storage vdc:clo order-hiber#pl[{args:{host:"$(name)"}}]
$data remove storage vdc:clo order-hiber#pl[{args:{host:"$(name)"}}]
execute if data storage _ List[0] run function _clo:order/wake.pl.import