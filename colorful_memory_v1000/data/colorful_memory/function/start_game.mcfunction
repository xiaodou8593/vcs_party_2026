#colorful_memory:start_game
# colorful_memory:main调用

# 设置游戏开始
data modify entity 0-0-0-0-0 Pos set from storage vp_core:io field_center
execute at 0-0-0-0-0 summon minecraft:marker run tag @s add bca_colorful_memory_center_marker
tp 0-0-0-0-0 0 0 0
tag @e[tag=bca_colorful_memory_center_marker,limit=1] add vp_instance
scoreboard objectives add CMgloCtir dummy {"text":"有色记忆全局容器"}
time set noon
gamerule keepInventory true
gamerule doMobSpawning false
gamerule doDaylightCycle false
gamerule doWeatherCycle false
gamerule mobGriefing false
scoreboard players set #state CMgloCtir -1
scoreboard players set @a[tag=vp_gamer] CMplayerReachedLevel 0
bossbar add colorful_memory:time {"text":""}
bossbar set colorful_memory:time players @a[tag=vp_player]
bossbar set colorful_memory:time max 300
scoreboard players set #timer CMgloCtir 300
scoreboard players set #reached_level CMgloCtir -1
bossbar set colorful_memory:time value 300
bossbar set colorful_memory:time name {"text":"即将开始","color":"white","bold":true}
bossbar set colorful_memory:time color white
tellraw @a {"text":"[有色记忆]即将开始，待会儿努力记住颜色，后续颜色将隐藏，每隔一段时间消失一种对应颜色的方块，坚持越久即可获得越多绿宝石","color":"aqua"}
function colorful_memory:bca/create_disappear_sequence
tag @a remove colorful_memory_alive
tag @a[tag=vp_gamer] add colorful_memory_alive
title @a clear
title @a[tag=colorful_memory_alive] times 0t 1d 0t

# 下一刻跳转到进行状态
data modify storage vp_core:io game_state set value "running"

# 不满足开始条件则跳转到结束状态
function colorful_memory:_start_check
execute if score res int matches 0 run data modify storage vp_core:io game_state set value "over"