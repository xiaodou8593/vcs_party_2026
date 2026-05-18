##function _clo:order/_import.simplocal

## 默认参数
data modify storage _ import-default set from storage vdc:clo order-data.import-default
    ## 快速格式
    # i:f(abc) a->exe b->binterpret 百位数表示执行形式(exe) 十位数表示是否复解析 等等。存在该参数时，根据该参数调取不同的表格。
    #execute if data storage _ import:{f:} ...
data modify storage _ import-default merge from storage _ import
data modify storage _ import set from storage _ import-default
## 缺省参数补全 / 修改
execute unless data storage _ import.delay if data storage _ import.after run data modify storage _ import.delay set from storage _ import.after
execute if data storage _ import.condition run data modify storage _ import.type set value "condition"
# execute if data storage _ import.cmds run data modify storage _ import.exe set value "cmds"
# execute if data storage _ import.sto[3] run data modify storage _ import.exe set value "func4"
# execute if data storage _ import.sto[15] run data modify storage _ import.exe set value "func16"
    # 默认补全唯一识别码
    scoreboard players set sign _ 0
    execute if data storage _ import.name run scoreboard players set sign _ 1
    execute if data storage _ import.id run scoreboard players set sign _ 2
    execute unless data storage _ import.id run function _clo:order/import_/str_id/name-uuid
    # 为 host 建立 xid
    execute unless score @s xid matches -2147483648..2147483647 run function vdc:_assign_xid
    # 监视 host
    function vdc:built_in/retriever/_monitor.sick

## 删去重复任务
# 如无 name 或 id，则以默认格式识别码（执行者UUID等信息）和命令来移除任务。
execute if score sign _ matches 0 run function _clo:order/remove/id-cmd-clear with storage _ import
execute if score sign _ matches 1.. run function _clo:order/remove/id-clear with storage _ import
#
#tp 0-0-0-0-3 ~ ~ ~ ~ ~
#    data modify storage _ import.args.pos set from entity 0-0-0-0-3 Pos
#tp 0-0-0-0-3 0.0 0.0 0.0
#
## 参数
function _clo:order/args/as-at

## 定时
function _clo:order/import/time
## 