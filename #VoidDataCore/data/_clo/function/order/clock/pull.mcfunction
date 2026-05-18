$execute unless data storage vdc:clo order[{timeslot:[$(time)]}] run return run scoreboard players set clo>order.active sys 0
$data modify storage _ clo.compound set from storage vdc:clo order[{timeslot:[$(time)]}]
$data remove storage vdc:clo order[{timeslot:[$(time)]}]
data modify storage vdc:clo order prepend from storage _ clo.compound
scoreboard players set clo>order.active sys 1