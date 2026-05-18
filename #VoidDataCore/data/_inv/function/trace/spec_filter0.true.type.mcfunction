#> _inv:trace/spec_filter0.true.type
#
tag @s add _inv.trace.diff
# 行为类型判断
execute store result score a _ run data get storage _ output[-1].from.count
execute store result score b _ run data get storage _ output[-1].to.count
    execute store result storage _ output[-1].delta int 1 run scoreboard players operation b _ -= a _
        #
        execute unless data storage _ output[-1].to.id store result storage _ output[-1].action_code int -10 run return run data modify storage _ output[-1].action set value "remove"
        execute unless data storage _ output[-1].from.id store result storage _ output[-1].action_code int 10 run return run data modify storage _ output[-1].action set value "move"
        #
        execute if score b _ matches 1.. store result storage _ output[-1].action_code int 1 run return run data modify storage _ output[-1].action set value "plus"
        execute if score b _ matches ..-1 store result storage _ output[-1].action_code int -1 run return run data modify storage _ output[-1].action set value "minus"
        #
        data modify storage _ _ set from storage _ output[-1].to.id
        execute store result score _ _ run data modify storage _ _ set from storage _ output[-1].from.id
            execute if data storage _ output[-1].from.id if data storage _ output[-1].to.id if score _ _ matches 1 store result storage _ output[-1].action_code int 0 run return run data modify storage _ output[-1].action set value "exchange"