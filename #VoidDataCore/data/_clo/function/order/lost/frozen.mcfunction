## 计算剩余时间
#tellraw @a ["\u00a7a█ ",{nbt:"clo.action.time",storage:"_"}]
execute store result score time _ run data get storage _ clo.action.time
scoreboard players operation time _ -= time sys
    execute store result storage _ clo.action.after int 1 run scoreboard players get time _
    data remove storage _ clo.action.time
        # 收纳
        data modify storage vdc:clo order-hiber#npen append from storage _ clo.action