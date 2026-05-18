##
# inputs: sto(_,import) { s:id c:args:{ s:host } }
data modify storage _ args.id set from storage _ import.id
data modify storage _ args.host set from storage _ import.args.host
    return run function _clo:order/if/m.id-host with storage _ args
##  