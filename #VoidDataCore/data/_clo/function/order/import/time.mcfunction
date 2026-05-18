### 保存输入
#execute unless score clo>order.save_import setting matches 0 run data modify storage vdc:clo import-save set from storage _ import


## 解析
#data modify storage _ list set value [I;0]
#execute store result score return _ run data modify storage _ list append from storage _ import.time
execute if data storage _ import.after run function _clo:order/import/time.interpret

## 输入
    # 时间
    data modify storage _ import-tmp.time set from storage _ import.time
    # 计算余数以便后续导入
    execute store result score order.mod _ run data get storage _ import.time
    execute store result storage _ import-tmp.mod int 1 run scoreboard players operation order.mod _ %= 4 num
# 查询是否存在
execute store result score return _ run function _clo:order/import/query.timeslot with storage _ import-tmp
    # 如果已存在则导入
    execute if score return _ matches 1 run return run function _clo:order/import/import with storage _ import-tmp
    # 如果不存在则创建
    data modify storage _ clo.timeslot set value []
    data modify storage _ clo.timeslot prepend from storage _ import.time
    function _clo:order/timeslot.create
    function _clo:order/import/import with storage _ import-tmp

### 返回输入
#execute unless score clo>order.save_import setting matches 0 run data modify storage _ import set from storage vdc:clo import-save