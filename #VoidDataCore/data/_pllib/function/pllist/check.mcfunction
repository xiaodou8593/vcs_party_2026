## 检测变动
execute if score pl_count sys = #old_pl_count sys run return run scoreboard players operation #old_pl_count sys = pl_count sys
execute if score pl_count sys > #old_pl_count sys run return run function _pllib:pllist/check.update
    # else
    scoreboard players operation #old_pl_count sys = pl_count sys
# 变动后执行退出处理
data modify storage _ raw set value {"selector":"@a","separator":{"text":"sep","color":"black"}}
item replace entity 0-0-0-0-3 contents with oak_sign
data modify storage _ pllist set value []
    # 获取选择器组件输出
    execute as 0-0-0-0-3 run item modify entity @s contents vdc:nbtool/interpret
    data modify storage _ op set from entity 0-0-0-0-3 item.components."minecraft:custom_name"
        # 抓取离去玩家进行处理
        execute unless data storage _ op.extra run data modify storage _ pllist append from storage _ op
        data modify storage _ pllist set from storage _ op.extra
        data remove storage _ pllist[{"color":"black"}]
                    #tellraw @a ["\u00a7a█ ",{nbt:pllist,storage:":"}]
            # 
            execute as @a run function _pllib:pllist/filter with entity @s
                #tellraw @a ["\u00a7e█ ",{nbt:pllist,storage:":"}]
            function _pllib:pllist/process
                # 统一格式
                data modify storage : pllist set value []
                execute if data storage _ pllist[0] run function _pllib:pllist/reform
                        #tellraw @a ["\u00a7c█ ",{nbt:pllist,storage:":"}]
# tellraw @a {nbt:'item.components."minecraft:custom_name"',entity:"0-0-0-0-3"}