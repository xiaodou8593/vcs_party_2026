#> _inv:trace/contrast.others
#execute if entity @s run say othhhhers
#say oth

### 输出变化区间
#data modify storage _ diff.cursor set value {from:{},to:{},action:"move",action_code:10}
#data modify storage _ diff.cursor.to set from storage _ __[0].cursor
## 筛选变化格位
# 输入待筛选列表及特征参数
data modify storage _ attr set value {}
    #data remove storage _ attr.count
        # 筛选
        # !!! 因为没有可筛选的特征，执行次数会随背包物品的增多而升高。
        scoreboard players set filter _ 0
            data remove storage _ diff
            execute if entity @s[tag=_inv.trace.diff.inv] run function _inv:trace/spec_filter/auto.inv
            execute if entity @s[tag=_inv.trace.diff.ender] run function _inv:trace/spec_filter/auto.ender
            execute if entity @s[tag=_inv.trace.diff.equip] run function _inv:trace/spec_filter/auto.equip
            execute if entity @s[tag=_inv.trace.diff.craft] run function _inv:trace/spec_filter/auto.craft
# 输出信号
execute store result score count#Total _ run data get storage _ diff.Total
    
    # 获得 | 特征: 其他不变，存在移来(move)或增加行为 | 考虑到末影箱和合成栏只能通过命令“获得”，暂时不追踪此二者。
        # 物品栏
        execute if entity @s[tag=_inv.trace.diff.inv,tag=!_inv.trace.diff.ender,tag=!_inv.trace.diff.craft] if data storage _ diff.Total[{action:"plus"}] run tag @s add _inv.trace.fetched
        execute if entity @s[tag=_inv.trace.diff.inv,tag=!_inv.trace.diff.ender,tag=!_inv.trace.diff.craft] if data storage _ diff.Total[{action:"move"}] run tag @s add _inv.trace.fetched
           # 检查是否存在其他行为
           execute store result score count#0 _ if data storage _ diff.Total[{action:"plus"}]
           execute store result score count#1 _ if data storage _ diff.Total[{action:"move"}]
            scoreboard players operation count#0 _ += count#1 _
                #
                execute unless score count#0 _ = count#Total _ run tag @s remove _inv.trace.fetched
        execute if entity @s[tag=_inv.trace.fetched] run return 1
                        ## 末影箱
                        #execute if entity @s[tag=!_inv.trace.diff.inv,tag=_inv.trace.diff.ender,tag=!_inv.trace.diff.craft] if data storage _ diff.Ender[{action:plus}] run tag @s add _inv.trace.fetch
                        #execute if entity @s[tag=!_inv.trace.diff.inv,tag=_inv.trace.diff.ender,tag=!_inv.trace.diff.craft] if data storage _ diff.Ender[{action:move}] run tag @s add _inv.trace.fetch
    # 失去 | 总称：失去 reduce 总信号 _inv.trace.reduced | 特征：存在移走(remove)或减少行为, 但不存在其他行为
        # 检查是否存在其他行为
        execute store result score count#0 _ if data storage _ diff.Total[{action:"minus"}]
        execute store result score count#1 _ if data storage _ diff.Total[{action:"remove"}]
         scoreboard players operation count#0 _ += count#1 _
        # 
        execute if score count#0 _ = count#Total _ if data storage _ diff.Total[{action:"minus"}] unless data storage _ diff.Total[1] run tag @s add _inv.trace.reduce.1
        execute if score count#0 _ = count#Total _ if data storage _ diff.Total[{action:"minus"}] run tag @s add _inv.trace.reduced
        execute if score count#0 _ = count#Total _ if data storage _ diff.Total[{action:"remove"}] run tag @s add _inv.trace.reduce.removed
            execute if entity @s[tag=_inv.trace.reduce.remove] run tag @s add _inv.trace.reduced
            execute if entity @s[tag=_inv.trace.reduce.1] run tag @s add _inv.trace.reduced
        # 丢弃
        tag @s add _
        execute as @e[limit=1,nbt={Age:0s}] on origin if entity @s[tag=_] run tag @s add _inv.trace.reduce.thrown
            execute if entity @s[tag=_inv.trace.reduce.thrown] run tag @s add _inv.trace.thrown
        tag @s remove _
    execute if entity @s[tag=_inv.trace.reduced] run return -1
    # 物品组件变更 | 特征：非上述，行为类型为 change
    execute if data storage _ diff.Total[{action:"change"}] run return run say changed
        # 
    # 交换 | 特征：非上述则为交换
    tag @s add _inv.trace.exchange