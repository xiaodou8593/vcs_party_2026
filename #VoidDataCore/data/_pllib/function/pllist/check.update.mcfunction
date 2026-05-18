# 变动后执行退出处理
# say update
scoreboard players operation #old_pl_count sys = pl_count sys
#
data modify storage _ raw set value {"selector":"@a","separator":{"text":"sep","color":"black"}}
item replace entity 0-0-0-0-3 contents with oak_sign
data modify storage _ pllist set value []
    # 获取选择器组件输出
    execute as 0-0-0-0-3 run item modify entity @s contents vdc:nbtool/interpret
    data modify storage _ op set from entity 0-0-0-0-3 item.components."minecraft:custom_name"
        # 统一格式
        execute unless data storage _ op.extra run data modify storage _ pllist append from storage _ op
        data modify storage _ pllist set from storage _ op.extra
        data remove storage _ pllist[{"color":"black"}]
        #tellraw @a ["\u00a7a█ ",{nbt:pllist,storage:"_"}]
            # 因为是增加所以必然会有元素。
            data modify storage : pllist set value []
            function _pllib:pllist/reform

# tellraw @a {nbt:'item.components."minecraft:custom_name"',entity:"0-0-0-0-3"}