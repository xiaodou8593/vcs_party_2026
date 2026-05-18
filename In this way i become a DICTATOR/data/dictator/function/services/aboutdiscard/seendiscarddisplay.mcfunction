#tellraw @a [{"text": "由于","color": "gold"},{"selector":"@s"},{"text": "白天选择弃票，现公布其在弃牌堆中所弃身份牌:","color": "gold"}]
#tellraw @a [{"text": "由于无人在白天选择弃票，不公布任何玩家在弃牌堆中所弃身份牌:","color": "gold"}]
execute if data storage dictator:pools nightPoolOpen[0] unless data storage dictator:pools nightPoolOpen[{stop:1b}] run data remove storage dictator:pools nightPoolOpen[0]

execute if data storage dictator:pools nightPoolOpen[0] unless data storage dictator:pools nightPoolOpen[{stop:1b}] run tellraw @a [{"storage":"dictator:pools","nbt":"nightPoolOpen[0].Player","interpret":true},{"text":"丢弃了","color": "gold"},{"storage":"dictator:pools","nbt":"nightPoolOpen[0].Item.components.minecraft:item_name","interpret":true}]
#让循环停止
execute unless data storage dictator:pools nightPoolOpen[0] run data modify storage dictator:pools nightPoolOpen set value [{stop:1b}]
#递归
execute if data storage dictator:pools nightPoolOpen[0] unless data storage dictator:pools nightPoolOpen[{stop:1b}] run function dictator:services/aboutdiscard/seendiscarddisplay