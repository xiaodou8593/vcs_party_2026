function #vdc:tri/pl.leave with storage : pllist[0]
data remove storage : pllist[0]
execute if data storage : pllist[0] run function _pllib:pllist/process