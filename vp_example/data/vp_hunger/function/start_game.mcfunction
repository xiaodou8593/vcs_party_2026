#vp_hunger:start_game
# vp_hunger:main调用

# 生成event实例
function vp_hunger:event/_zero
data modify storage vp_hunger:io event_state set value "waiting"
data modify storage vp_hunger:io event_next set value "supply"
scoreboard players set event_cd int 360
scoreboard players operation event_timer int = event_cd int
function vp_hunger:event/_gen

team add vp_hunger_supply
team modify vp_hunger_supply color light_purple

# 设置游戏开始
gamerule doMobLoot true
gamerule doMobSpawning true
gamerule doDaylightCycle true
gamerule doImmediateRespawn true
gamerule locatorBar false
gamerule spawnMonsters true
gamerule randomTickSpeed 3
gamerule mobGriefing true
gamerule playersNetherPortalDefaultDelay 2147483647

kill @e[type=item,tag=]

# 下一刻跳转到进行状态
data modify storage vp_core:io game_state set value "running"

# 不满足开始条件则跳转到结束状态
function vp_hunger:_start_check
execute if score res int matches 0 run data modify storage vp_core:io game_state set value "over"