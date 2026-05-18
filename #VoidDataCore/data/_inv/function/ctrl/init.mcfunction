##storage
    data modify storage vdc:pllib 0[].Inv set from storage vdc:inv default
    
#    say b
##配置
    #模块注册
    scoreboard players set inv VMR 000000001
    scoreboard players set inv VMVA 0
    scoreboard players set inv VMVB 0
    scoreboard players set inv VMVC 1
    #调用模块
    function _pllib:ctrl/load
##注册记分板
scoreboard objectives add inv.part.root dummy
scoreboard objectives add inv.part.backpack dummy
scoreboard objectives add inv.part.hotbar dummy
scoreboard objectives add inv.part.equip dummy
scoreboard objectives add inv.part.ender dummy
scoreboard objectives add inv.combo dummy
scoreboard objectives add inv.defcount dummy
scoreboard objectives add inv.tracing dummy
scoreboard objectives add inv.operating dummy
scoreboard objectives add inv.trace.disabled dummy


##分数初始化
    scoreboard players set @a inv.part.root 0
    scoreboard players set @a inv.part.backpack 0
    scoreboard players set @a inv.part.hotbar 0
    scoreboard players set @a inv.part.equip 0
    scoreboard players set @a inv.part.ender 0
    scoreboard players set @a inv.combo -1
    scoreboard players set @a inv.defcount 0
    # 参数
    scoreboard players set inv.tracer.history setting 3
    scoreboard players set inv.tracer.time_delay_limit.clicked.s2t setting 10
    scoreboard players set inv.tracer.time_delay_limit.clicked.s3t setting 20
##往没有Inv的空间里面注册Inv（确保单独运行init也能使用）
    #玩家空间注册
    data modify storage _ _ set value {0:{},1:[]}
        data modify storage _ _.0 set from storage vdc:pllib 0
        data modify storage _ _.1 append from storage _ _.0[{Inv:[]}]
        data remove storage _ _.0[{Inv:[]}]
        data modify storage vdc:pllib 0[].Inv set from storage vdc:inv default
            data modify storage _ _.1 append from storage _ _.0[]
                data modify storage vdc:pllib 0 set from storage _ _.1
                