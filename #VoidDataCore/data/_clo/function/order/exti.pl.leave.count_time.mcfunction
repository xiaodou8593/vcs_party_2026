## 计算剩余时间
#tellraw @a ["\u00a7a█ ",{nbt:"List[0].time",storage:"_"}]
execute store result score time _ run data get storage _ List[0].time
scoreboard players operation time _ -= time sys
    execute store result storage _ List[0].after int 1 run scoreboard players get time _
    data remove storage _ List[0].time
        # 尾递归
        data modify storage vdc:clo order-hiber#pl append from storage _ List[0]
        data remove storage _ List[0]
        execute if data storage _ List[0] run function _clo:order/exti.pl.leave.count_time