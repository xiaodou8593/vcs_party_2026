data modify storage _ List set value []
data modify storage _ List#0 set value []
data modify storage _ List#1 set value []
$data modify storage _ List append from storage vdc:clo order[].mission[][{args:{host:"$(name)"}}]
$data remove storage vdc:clo order[].mission[][{args:{host:"$(name)"}}]
    #
    data remove storage _ List[{lost:"drop"}]
    data modify storage _ List#0 set from storage _ List[{lost:"frozen"}]
        execute if data storage _ List#0[0] run function _clo:order/lost/pull_all.frozen
    data modify storage vdc:clo order-hiber#npen append from storage _ List[{lost:"init"}]
    data modify storage _ List#1 set from storage _ List[{lost:"reclock"}]
        execute if data storage _ List#1[0] run function _clo:order/lost/pull_all.reclock