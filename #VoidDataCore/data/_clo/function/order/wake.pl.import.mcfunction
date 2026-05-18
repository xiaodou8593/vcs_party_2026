## 计算剩余时间
#tellraw @a ["\u00a7a█ ",{nbt:"List[0].time",storage:"_"}]
data modify storage _ import set from storage _ List[0]
function _clo:order/import/time
        # 尾递归
        data remove storage _ List[0]
        execute if data storage _ List[0] run function _clo:order/wake.pl.import