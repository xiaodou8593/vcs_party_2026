## _clo:order/import.normal
# input:  sto(_,import){s:id s:name i:time|i:after s:type(direct|condition*) s:exe(cmd|interpret**) **cmd_format:[""|{s:var}|{s:iter}], **iters:[{s:name i:step i:max i:init }] s:end(drop|tilsuc*1|loop*1) *c:condition{s:cmd} *?c:fallback{s:cmd} **/s:cmd 1*s:delay *s:delay, ?c:args{ 1*?s:host }, 1*?s:lost(?=wait|find|reclock)}
# tilsuc: 直到成功...
# time 为 string 时，解析为相对值
# iters 中 name 对应的键值对必须在 args 里存在，使用 import/time 裸导入时不提供防呆。
## 检查必需项
    # 空缺
    scoreboard players set import.predi _ 0
    execute if data storage _ import.id if data storage _ import.name if data storage _ import.time unless data storage _ import.after if data storage _ import.type if data storage _ import.exe if data storage _ import.end run scoreboard players add import.predi _ 1
    execute if data storage _ import.id if data storage _ import.name unless data storage _ import.time if data storage _ import.after if data storage _ import.type if data storage _ import.exe if data storage _ import.end run scoreboard players add import.predi _ 1
    execute if data storage _ import{exe:"func4"} unless data storage _ import.sto run scoreboard players set import.predi _ 0
    execute if data storage _ import{exe:"func16"} unless data storage _ import.sto run scoreboard players set import.predi _ 0
    execute if data storage _ import{exe:"cmd"} unless data storage _ import.cmd run scoreboard players set import.predi _ 0
    execute if data storage _ import{exe:"cmds"} unless data storage _ import.sto run scoreboard players set import.predi _ 0
    execute if data storage _ import{type:"condition"} unless data storage _ import.condition.cmd run scoreboard players set import.predi _ 0
    execute if data storage _ import{type:"condition"} unless data storage _ import.delay run scoreboard players set import.predi _ 0
    execute if score import.predi _ matches 0 run return run tellraw @a {"translate": "vdc.clo.order.error.format_incomplete","fallback": "!!VDC-CLO: 任务格式不全 order.error.format_incomplete","color":"red"}
    # 格式错误
    data modify storage _ list set value [""]
    execute store result score return _ run data modify storage _ list append from storage _ import.delay
    execute if data storage _ import{type:"condition"} if score return _ matches 0 run return run tellraw @a {"translate": "vdc.clo.order.error.format_illegal","fallback": "!!VDC-CLO: 任务格式错误 order.error.format_incomplete","color":"red"}

    ## 删去重复任务
    function _clo:order/remove/id-cmd-clear with storage _ import
## 定时
function _clo:order/import/time
## 