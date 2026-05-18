# 计算下界
scoreboard players operation order.lower _ = order.time _
scoreboard players operation order.lower _ /= 4 num
scoreboard players operation order.lower _ *= 4 num

data modify storage vdc:clo order append value {timeslot:[0,0,0,0],mission:[[],[],[],[]]}
    #
    execute store result storage vdc:clo order[-1].timeslot[0] int 1 run scoreboard players get order.lower _
    #
    scoreboard players add order.lower _ 1
    execute store result storage vdc:clo order[-1].timeslot[1] int 1 run scoreboard players get order.lower _
    #
    scoreboard players add order.lower _ 1
    execute store result storage vdc:clo order[-1].timeslot[2] int 1 run scoreboard players get order.lower _
    #
    scoreboard players add order.lower _ 1
    execute store result storage vdc:clo order[-1].timeslot[3] int 1 run scoreboard players get order.lower _

# 递归
data remove storage _ clo.timeslot[0]
function _clo:order/timeslot.create.rm
execute if data storage _ clo.timeslot[0] run function _clo:order/timeslot.create