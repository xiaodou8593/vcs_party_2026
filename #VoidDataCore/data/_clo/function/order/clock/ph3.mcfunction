## 无任务休眠
execute if score clo>order.active sys matches 0 run return 0
## 执行任务
execute if data storage vdc:clo order[0].mission[3][0] run function _clo:order/clock/ph3.loop
## 删除任务
execute if score clo>order.active sys matches 1 run data remove storage vdc:clo order[0]