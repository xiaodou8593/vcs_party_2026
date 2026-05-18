# input time( 时间参数 )
$scoreboard players set a _ $(time)
scoreboard players operation a _ %= 4 num
$execute if score a _ matches 0 run data remove storage vdc:clo order[{timeslot:[$(time)]}].mission[0][{id:"$(id)"}]
$execute if score a _ matches 1 run data remove storage vdc:clo order[{timeslot:[$(time)]}].mission[1][{id:"$(id)"}]
$execute if score a _ matches 2 run data remove storage vdc:clo order[{timeslot:[$(time)]}].mission[2][{id:"$(id)"}]
$execute if score a _ matches 3 run data remove storage vdc:clo order[{timeslot:[$(time)]}].mission[3][{id:"$(id)"}]