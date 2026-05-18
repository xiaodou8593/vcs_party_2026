#

data modify storage _ clo.time set from storage _ clo.timeslot[0]
execute store result score return _ run function _clo:order/import/query.timeslot
execute if score return _ matches 0 run return run data remove storage _ clo.timeslot[0]
execute if data storage _ clo.timeslot[0] run function _clo:order/timeslot.create.rm