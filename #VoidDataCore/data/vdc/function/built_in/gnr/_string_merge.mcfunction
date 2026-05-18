# inputs: sto(_){ str:["","" .. ] }
data modify storage _ a set from storage _ str[0]
data modify storage _ b set from storage _ str[1]
function vdc:built_in/gnr/m.string_merge-2-serial with storage _
data remove storage _ str[0]
execute if data storage _ str[0] run function vdc:built_in/gnr/p/string_merge with storage _