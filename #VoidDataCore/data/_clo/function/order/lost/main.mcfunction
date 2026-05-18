#$say $(host)
#execute unless score $(host) xid matches -2147483648..2147483647 run return run function _clo:order/lost/drop
$execute unless score $(host) xid matches -2147483648..2147483647 run return run function _clo:order/lost/dead with storage _ clo.action.args 
                                #execute if data storage _ clo.action{lost:"frozen"} run return run function _clo:order/lost/frozen
    # else
    $scoreboard players set $(host) clo.order.hiber 1
    $execute store result score return _ run data get storage vdc:clo order[].mission[][{args:{host:"$(host)"}}]
    function _clo:order/lost/check
    execute if score return _ matches 2.. run function _clo:order/lost/pull_all
