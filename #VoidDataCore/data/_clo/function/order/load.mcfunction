#data modify storage vdc:clo order set value [[ [[]], [[]], [[]], [[]]], [ [[],[]], [[],[]], [[],[]], [[],[]]], [ [[],[]], [[],[]], [[],[]], [[],[]]],  ]
# 格式 order[{timeslot:[t, t+1, t+2, t+3],mission:[[],[],[],[]]}] t 为 4 的倍数。函数依赖 p4t 异步慢频执行。
data modify storage vdc:clo order set value []
function _clo:async/p4t/load
function _pllib:ctrl/load
# 数据
data modify storage vdc:clo order-data set value {import-default:{type:"direct",time:"1",exe:"cmd",end:"drop",cmd:"return 1"}}
scoreboard players set clo>order VMR 1

# 记分板
scoreboard objectives add clo.order.hiber dummy
#scoreboard objectives add clo.order.mission_count dummy