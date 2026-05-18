# > _inv:trace/test
say ____
execute if entity @s[tag=_inv.trace.diff] run say 不同
execute if entity @s[tag=_inv.trace.diff.cursor] run say 不同-光标
execute if entity @s[tag=_inv.trace.diff.inv] run say 不同-物品栏
execute if entity @s[tag=_inv.trace.diff.ender] run say 不同-末影箱
execute if entity @s[tag=_inv.trace.diff.craft] run say 不同-合成栏
execute if entity @s[tag=_inv.trace.thrown] run say 丢弃
execute if entity @s[tag=_inv.trace.clicked] run say 点击
execute if entity @s[tag=_inv.trace.draw] run say 拿到捏点
execute if entity @s[tag=_inv.trace.draw.delve] run say 翻出（从收纳袋等）
execute if entity @s[tag=_inv.trace.draw.stack] run say 拿起一叠
execute if entity @s[tag=_inv.trace.draw.half] run say 拿起半叠
execute if entity @s[tag=_inv.trace.put.exchange] run say 交换捏点
execute if entity @s[tag=_inv.trace.put.exchange] run say 交换(捏点)
execute if entity @s[tag=_inv.trace.put] run say 放下捏点
execute if entity @s[tag=_inv.trace.put.dump] run say 倒出（从收纳袋等）
execute if entity @s[tag=_inv.trace.put.all] run say 放下全部
execute if entity @s[tag=_inv.trace.put.some] run say 放下一些
execute if entity @s[tag=_inv.trace.put_to.thrown] run say 放到-丢弃
execute if entity @s[tag=_inv.trace.put_to.1] run say 放到一个格子
execute if entity @s[tag=_inv.trace.put_to.multi] run say 放到多个格子
execute if entity @s[tag=_inv.trace.open_item_slots] run say 打开带格子的GUI
execute if entity @s[tag=_inv.trace.fetched] run say 捡起
execute if entity @s[tag=_inv.trace.reduced] run say 失去
execute if entity @s[tag=_inv.trace.reduce.1] run say 失去一个
execute if entity @s[tag=_inv.trace.reduce.removed] run say 失去一叠
execute if entity @s[tag=_inv.trace.reduce.thrown] run say 失去-丢弃
execute if entity @s[tag=_inv.trace.exchange] run say 交换 (Shift+物品)
execute if entity @s[tag=_inv.trace.clicked.s2t] run say 双击
execute if entity @s[tag=_inv.trace.clicked.s3t] run say 三击
say ____