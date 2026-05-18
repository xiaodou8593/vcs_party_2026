
## 行为类型判断
# 异同判定
    # 
    data modify storage _ __ set value [{},{}]
        # 输入
        data modify storage _ __[0] set from storage _ diff.cursor.from
        data modify storage _ __[1] set from storage _ diff.cursor.to
            # 预处理
            data remove storage _ __[].count
                # 处理
                data modify storage _ _ set from storage _ __[0]
                execute store result score _ _ run data modify storage _ _ set from storage _ __[1]
# 分类
    # 同 or 无
    execute if score _ _ matches 0 run function _inv:trace/contrast.put.type.0
    execute unless data storage _ diff.cursor.to.id if score _ _ matches 1 run function _inv:trace/contrast.put.type.0
    tag @s add _
    execute as @e[limit=1,nbt={Age:0s}] on origin if entity @s[tag=_] run tag @s add _inv.trace.put_to.thrown
        execute if entity @s[tag=_inv.trace.put_to.thrown] run tag @s add _inv.trace.thrown
    tag @s remove _
    # 异
    execute if data storage _ diff.cursor.to.id if score _ _ matches 1 run tag @s add _inv.trace.put.exchange
    execute if data storage _ diff.cursor.to.id if score _ _ matches 1 store result storage _ diff.cursor.action_code int 0 run data modify storage _ diff.cursor.action set value "exchange"

#    say type