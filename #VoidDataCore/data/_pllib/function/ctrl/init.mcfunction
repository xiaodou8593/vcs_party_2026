##storage
    data modify storage vdc:pllib 0 set value []

#    say b
##配置
    scoreboard players set pllib VMR 000000001
    scoreboard players set pllib VMVA 0
    scoreboard players set pllib VMVB 0
    scoreboard players set pllib VMVC 1
##为没有注册空间的玩家注册（确保单独运行init也能使用）
    #玩家空间注册
        execute as @a run function _pllib:pl_init
##记分板
    scoreboard objectives add _pllib.tag dummy