$execute unless data storage vdc:pllib 0[{uid:$(uid)}] run data modify storage vdc:pllib 0 append from storage _ _
$execute if data storage vdc:pllib 0[{uid:$(uid)}] run data modify storage vdc:pllib 0[{uid:$(uid)}] merge from storage _ _
