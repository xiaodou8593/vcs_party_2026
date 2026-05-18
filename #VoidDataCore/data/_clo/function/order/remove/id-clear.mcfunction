$execute store result score stat _ if data storage vdc:clo order[{mission:[[{id:"$(id)"}]]}].mission[][]
$execute if score stat _ matches 1 run return run data remove storage vdc:clo order[{mission:[[{id:"$(id)"}]]}]
$data remove storage vdc:clo order[].mission[][{id:"$(id)"}]