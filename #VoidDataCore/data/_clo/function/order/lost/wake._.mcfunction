$data modify storage _ List append from storage vdc:clo order-hiber#npen[{args:{host:"$(selector)"}}]
$data remove storage vdc:clo order-hiber#npen[{args:{host:"$(selector)"}}]
$scoreboard players reset $(selector) clo.order.hiber
execute if data storage _ List[0] run function _clo:order/lost/wake.__