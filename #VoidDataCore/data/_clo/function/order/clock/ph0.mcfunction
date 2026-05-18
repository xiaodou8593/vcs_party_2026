## 拉取任务
function _clo:order/clock/pull with storage :
## 无任务休眠
execute if score clo>order.active sys matches 0 run return 0
#execute if score clo>order.active sys matches 1 run say active
## 执行任务
execute if data storage vdc:clo order[0].mission[0][0] run function _clo:order/clock/ph0.loop