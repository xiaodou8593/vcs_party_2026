execute on origin at @s if loaded ~ ~ ~ run return 2
## 出界后处理
    # 丢失判定
    scoreboard players set miss _ 1
    execute on origin run scoreboard players set miss _ 0
        # 丢失处理  稍后再写，先留着
        execute if score miss _ matches 1 run return fail
    # 默认处理
    execute unless score @s vdc.rtvr.plan matches -2147483648..-1 unless score @s vdc.rtvr.plan matches 1..2147483647 on origin run function vdc:built_in/retriever/tracing
    execute unless score @s vdc.rtvr.plan matches -2147483648..-1 unless score @s vdc.rtvr.plan matches 1..2147483647 run return run kill @s
    # 强制加载区块
    execute if score @s vdc.rtvr.plan matches 1 on origin at @s unless function vdc:built_in/retriever/plan.load run return 2
    # 执行动态函数
    execute if score @s vdc.rtvr.plan matches -1 on origin unless function vdc:built_in/retriever/plan.run_cmd run return -1
    execute if score @s vdc.rtvr.plan matches -2 on origin unless function vdc:built_in/retriever/plan.run_cmd run kill @s
    # 销毁处理 先空着。