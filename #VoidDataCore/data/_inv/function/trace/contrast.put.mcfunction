## 输出变化区间

#say put
data remove storage _ diff
execute if data storage _ __[0].cursor.id run data modify storage _ diff.cursor set value {from:{},to:{},action:"minus"}
execute unless data storage _ __[0].cursor.id run data modify storage _ diff.cursor set value {from:{},to:{},action:"remove"}
data modify storage _ diff.cursor.from set from storage _ __[1].cursor
data modify storage _ diff.cursor.to set from storage _ __[0].cursor
## 筛选变化格位
# 输入待筛选列表及特征参数
data modify storage _ attr set from storage _ diff.cursor.from
    data remove storage _ attr.count
    #输入
    function _inv:trace/spec_filter/input.raw
        # 筛选
        scoreboard players set filter _ 0
            execute if entity @s[tag=_inv.trace.diff.inv] run function _inv:trace/spec_filter/auto.inv
            execute if entity @s[tag=_inv.trace.diff.equip] run function _inv:trace/spec_filter/auto.equip
            execute if entity @s[tag=_inv.trace.diff.ender] run function _inv:trace/spec_filter/auto.ender
            execute if entity @s[tag=_inv.trace.diff.craft] run function _inv:trace/spec_filter/auto.craft
                # 检测是否为双击/三击
                ## 2
                    #
                    # sto _ __ 为 Record
                    data modify storage _ _ set value [{},{}]
                        data modify storage _ _[0] set from storage _ __[0]
                        data remove storage _ _[0].time_stamp
                        data modify storage _ _[1] set from storage _ __[2]
                        data remove storage _ _[1].time_stamp
                            execute store result score _ _ run data modify storage _ _[0] set from storage _ _[1]
                    #
                    execute store result score a _ run data get storage _ __[1].time_stamp
                    execute store result score b _ run time query gametime
                        scoreboard players operation b _ -= a _
                execute if score _ _ matches 0 if score b _ <= inv.tracer.time_delay_limit.clicked.s2t setting run tag @s add _inv.trace.clicked.s2t
                execute if score _ _ matches 0 if score b _ matches ..4 run tag @s add _inv.trace.clicked.double
                #scoreboard players operation a sign = b _
                #scoreboard players operation b sign = _ _
                #scoreboard players operation setting sign = inv.tracer.time_delay_limit.clicked.s2t setting
                ## 3
                    #
                    data modify storage _ _ set value [{},{}]
                        data modify storage _ _[0] set from storage _ __[1]
                        data remove storage _ _[0].time_stamp
                        data modify storage _ _[1] set from storage _ __[3]
                        data remove storage _ _[1].time_stamp
                            execute store result score _ _ run data modify storage _ _[0] set from storage _ _[1]
                    #
                    execute store result score a _ run data get storage _ __[2].time_stamp
                    execute store result score b _ run time query gametime
                        scoreboard players operation b _ -= a _
                execute if score _ _ matches 0 if score b _ <= inv.tracer.time_delay_limit.clicked.s3t setting run tag @s add _inv.trace.clicked.s3t
                execute if entity @s[tag=_inv.trace.clicked.s3t] run tag @s remove _inv.trace.clicked.s2t
            # 行为类型判断
            function _inv:trace/contrast.put.type
                #
                data modify storage _ diff.Total prepend from storage _ diff.cursor

# 输出信号
    tag @s remove _inv.trace.holding
    # 放置
        # 来路: 放下了全部 / 部分 | 最终捏点是否有
        execute unless data storage _ diff.cursor.to.id run tag @s add _inv.trace.put.all
        execute if data storage _ diff.cursor.to.id run tag @s add _inv.trace.put.some
            # 捏点自身是否减少
            execute if entity @s[tag=_inv.trace.put.some] run function _inv:trace/contrast.put.cursor_item_count_check
        # 去路: 放到了多少格子
        execute store result score affected_slots _ if data storage _ diff.Total[]
        scoreboard players remove affected_slots _ 1
            execute if score affected_slots _ matches 1 run tag @s add _inv.trace.put_to.1
            execute if score affected_slots _ matches 2.. run tag @s add _inv.trace.put_to.multi
        # 减少了多少格子
        execute store result score filled_slots _ if data storage _ diff.Total[{action:"move"}]
    # 交换捏点放在分类函数下了