#> _inv:trace/contrast
# 上层 _inv:trace/--triggered.mcf

#
#data modify storage _ output set value []
    ## 检测是否变化

#    tellraw @a ["\u00a7c[TransO]",{"storage":"vdc:pllib","nbt":"0[0].buffer"},"\n","\u00a7a[]"]
    function _inv:trace/update with storage _
    $data modify storage _ Record set from storage vdc:pllib 0[{uid:$(uid)}].buffer.Inv.Record
    data modify storage _ __ set from storage _ Record
    # 捏点对比
    data modify storage _ _ set from storage _ __[1].cursor
    execute store result score _ _ run data modify storage _ _ set from storage _ __[0].cursor
    execute if score _ _ matches 1 run tag @s add _inv.trace.diff
    execute if score _ _ matches 1 run tag @s add _inv.trace.diff.cursor
        execute unless data storage _ __[1].cursor.id if data storage _ __[0].cursor.id run tag @s add _inv.trace.draw
        execute if data storage _ __[1].cursor.id run tag @s[tag=_inv.trace.diff.cursor] add _inv.trace.put
    # 变化检测

#    tellraw @a ["\u00a7c[TransA]",{"storage":"_","nbt":"__[0]"},"\n","\u00a7a[]"]

#    tellraw @a ["\u00a7c[TransB]",{"storage":"_","nbt":"__[1]"},"\n","\u00a7a[]"]
        # 物品栏
        data modify storage _ _ set from storage _ __[1].Inv
            execute store result score _ _ run data modify storage _ _ set from storage _ __[0].Inv
                #
                execute if score _ _ matches 1.. run tag @s add _inv.trace.diff
                execute if score _ _ matches 1.. run tag @s add _inv.trace.diff.inv
        # 装备
        data modify storage _ _ set from storage _ __[1].Equip
            execute store result score _ _ run data modify storage _ _ set from storage _ __[0].Equip
                #
                execute if score _ _ matches 1.. run tag @s add _inv.trace.diff
                execute if score _ _ matches 1.. run tag @s add _inv.trace.diff.equip
        # 末影箱
        data modify storage _ _ set from storage _ __[1].Ender
            execute store result score _ _ run data modify storage _ _ set from storage _ __[0].Ender
                #
                execute if score _ _ matches 1.. run tag @s add _inv.trace.diff
                execute if score _ _ matches 1.. run tag @s add _inv.trace.diff.ender
        # 合成栏
        data modify storage _ _ set from storage _ __[1].Craft
            execute store result score _ _ run data modify storage _ _ set from storage _ __[0].Craft
                #
                execute if score _ _ matches 1.. run tag @s add _inv.trace.diff
                execute if score _ _ matches 1.. run tag @s add _inv.trace.diff.craft
        # 确实发生改变则重置可触发状态 否则输出打开 gui 信号 并终止
        execute if entity @s[tag=_inv.trace.diff] run scoreboard players set @s inv.trace.disabled 0
        execute unless entity @s[tag=_inv.trace.diff] run return run tag @s add _inv.trace.open_item_slots
    ## 寻找变化的格位 / 输出特征信号 (tag)
    data modify storage _ diff set value {Removed:{Inv:[],Equip:[],Ender:[]},Arrived:{Inv:[],Equip:[],Ender:[]}}
        # 拿取 | 特征: 捏点自无变有
        execute if entity @s[tag=_inv.trace.draw] run function _inv:trace/contrast.draw
            # 点击 | 拿取的亚种 但需要单独检测
        # 放下 | 特征: 捏点发生变化 自有变无或减少
        execute if entity @s[tag=_inv.trace.put] run function _inv:trace/contrast.put
            # 交换 | 放下的亚种
        # 获得 | 捏点不变 物品增多或变化
        # 失去 | 捏点不变 物品减少或变化 整组变化可以快捷处理 丢弃可以取得特征快捷处理
        # 移动 | 捏点不变 物品变化
            # 暂时全部归入「其余」处理
            execute if entity @s[tag=!_inv.trace.diff.cursor] run function _inv:trace/contrast.others


    # 执行监控函数集
    ##
data modify storage _ History prepend value {diff:{}, raw:{}}
data modify storage _ History[0].diff set from storage _ diff
data modify storage _ History[0].raw set from storage _ raw
data remove storage _ History[10]