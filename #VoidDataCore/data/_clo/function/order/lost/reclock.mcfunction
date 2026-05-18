## 计算剩余时间
#tellraw @a ["\u00a7a█ ",{nbt:"List[0].time",storage:"_"}]
    data modify storage _ List#1[0].after set from storage _ clo.action.delay
        # 尾递归
        data modify storage vdc:clo order-hiber#npen append from storage _ clo.action