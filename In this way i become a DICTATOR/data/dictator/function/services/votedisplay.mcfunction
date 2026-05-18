#tellraw @a [{"selector":"@s"},{"text": "向","color": "gold"},{"selector":"@r","color": "white"},{"text": "投了一票！","color": "gold"}]
execute unless data storage dictator:pools daytimePool[{stop:1b}] if data storage dictator:pools daytimePool[0] run data remove storage dictator:pools daytimePool[0]
execute unless data storage dictator:pools daytimePool[{stop:1b}] if data storage dictator:pools daytimePool[0] run tellraw @a [{"storage":"dictator:pools","nbt":"daytimePool[0].string","interpret":true}]
execute unless data storage dictator:pools daytimePool[{stop:1b}] if data storage dictator:pools daytimePool[0] run function dictator:services/votedisplay
execute unless data storage dictator:pools daytimePool[0] run data modify storage dictator:pools daytimePool set value [{stop:1b}]