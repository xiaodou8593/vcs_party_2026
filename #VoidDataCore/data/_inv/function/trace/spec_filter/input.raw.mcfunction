data modify storage _ raw set value [[],[]]
   #输入
    # 物品栏
    execute if entity @s[tag=_inv.trace.diff.inv] run data modify storage _ raw[0] set from storage _ __[1].Inv
    execute if entity @s[tag=_inv.trace.diff.inv] run data modify storage _ raw[1] set from storage _ __[0].Inv
      execute if entity @s[tag=_inv.trace.diff.inv] if data storage _ raw[0][0] run data modify storage _ raw[0][].part set value "Inv"
      execute if entity @s[tag=_inv.trace.diff.inv] if data storage _ raw[1][0] run data modify storage _ raw[1][].part set value "Inv"
    # 物品栏
    execute if entity @s[tag=_inv.trace.diff.equip] run data modify storage _ raw[0] set from storage _ __[1].Equip
    execute if entity @s[tag=_inv.trace.diff.equip] run data modify storage _ raw[1] set from storage _ __[0].Equip
      execute if entity @s[tag=_inv.trace.diff.equip] if data storage _ raw[0][0] run data modify storage _ raw[0][].part set value "Equip"
      execute if entity @s[tag=_inv.trace.diff.equip] if data storage _ raw[1][0] run data modify storage _ raw[1][].part set value "Equip"
    # 末影箱
    execute if entity @s[tag=_inv.trace.diff.ender] run data modify storage _ raw[0] set from storage _ __[1].Ender
    execute if entity @s[tag=_inv.trace.diff.ender] run data modify storage _ raw[1] set from storage _ __[0].Ender
      execute if entity @s[tag=_inv.trace.diff.ender] if data storage _ raw[0][0] run data modify storage _ raw[0][].part set value "Ender"
      execute if entity @s[tag=_inv.trace.diff.ender] if data storage _ raw[1][0] run data modify storage _ raw[1][].part set value "Ender"
    # 合成栏
    execute if entity @s[tag=_inv.trace.diff.craft] run data modify storage _ raw[0] set from storage _ __[1].Craft
    execute if entity @s[tag=_inv.trace.diff.craft] run data modify storage _ raw[1] set from storage _ __[0].Craft
      execute if entity @s[tag=_inv.trace.diff.craft] if data storage _ raw[0][0] run data modify storage _ raw[0][].part set value "Craft"
      execute if entity @s[tag=_inv.trace.diff.craft] if data storage _ raw[1][0] run data modify storage _ raw[1][].part set value "Craft"
     
      execute if data storage _ raw[0][0] run data modify storage _ raw[0][].left set value 1b
      execute if data storage _ raw[1][0] run data modify storage _ raw[1][].right set value 1b
                    # 拿取-外界 | 特征: Inv 与 Ender 皆不变 | 不触发进度，需要从
                    #execute if entity @s[tag=!_inv.trace.diff] run data modify storage _ raw set from storage _ __[1].