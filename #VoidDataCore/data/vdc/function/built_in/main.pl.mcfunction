#uid
execute unless score @s uid matches -2147483648..2147483647 run function vdc:built_in/pl_init
## 基础触发器
# context
execute store result storage : :.uid int 1 run scoreboard players get @s uid
data modify storage _ uid set from storage : :.uid
    # 玩家死亡
    execute if score @s tri.pl.died matches 1.. run function vdc:built_in/tri/pl.died
    # 玩家重进游戏
    execute if score @s tri.pl.leave_game matches 1.. run function vdc:built_in/tri/pl.rejoin
    # 玩家重生
    execute if score @s tri.pl.time_since_death matches 1 run function #vdc:tri/pl.respawn