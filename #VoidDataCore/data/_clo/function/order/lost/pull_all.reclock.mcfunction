## 计算剩余时间
#tellraw @a ["\u00a7a█ ",{nbt:"List[0].time",storage:"_"}]
    data modify storage _ List#1[0].after set from storage _ List#1[0].delay
        # 尾递归
        data modify storage vdc:clo order-hiber#npen append from storage _ List#1[0]
        data remove storage _ List#1[0]
        execute if data storage _ List#1[0] run function _clo:order/lost/pull_all.reclock