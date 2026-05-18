## 输出变化区间
data modify storage _ diff.cursor set value {from: {}, to: {}, action: "move", action_code: 10}
data modify storage _ diff.cursor.to set from storage _ __[0].cursor
## 筛选变化格位
# 输入待筛选列表及特征参数
data modify storage _ attr set from storage _ diff.cursor.to
    data remove storage _ attr.count
    function _inv:trace/spec_filter/input.raw
        # 筛选
        scoreboard players set filter _ 1
        function _inv:trace/spec_filter with storage _
            execute if entity @s[tag=_inv.trace.diff.inv] run data modify storage _ diff.Inv set from storage _ output
            execute if entity @s[tag=_inv.trace.diff.ender] run data modify storage _ diff.Ender set from storage _ output
            execute if entity @s[tag=_inv.trace.diff.equip] run data modify storage _ diff.Equip set from storage _ output
            execute if entity @s[tag=_inv.trace.diff.craft] run data modify storage _ diff.Craft set from storage _ output
            data modify storage _ diff.Total set from storage _ output
            data modify storage _ diff.Total prepend from storage _ diff.cursor
# 输出信号
    execute unless data storage _ diff.Total[-1].to.id run tag @s add _inv.trace.draw.stack
    execute if data storage _ diff.Total[-1].to.id run tag @s add _inv.trace.draw.half
    execute if data storage _ diff.Total[-1].to.id if data storage _ diff.Total[{action:"change"}] run tag @s add _inv.trace.draw.delve

#    say draw
    tag @s add _inv.trace.holding
    execute if items entity @s player.cursor *[minecraft:custom_data={tags:["sys"]}] run tag @s add _inv.trace.clicked
    execute if items entity @s player.cursor *[minecraft:custom_data={tags:["sys"]}] run data modify storage _ item set from storage _ diff.cursor.to