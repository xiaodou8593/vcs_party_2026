##记分板及队伍创建
    #数据包注册表
    scoreboard objectives add DPR dummy
    #版本
    scoreboard objectives add DPV dummy
    scoreboard objectives add DPVA dummy
    scoreboard objectives add DPVB dummy
    scoreboard objectives add DPVC dummy
    #设置
    scoreboard objectives add setting dummy
    scoreboard objectives add rule dummy
    #系统参数
    scoreboard objectives add sys dummy
    #VDCBP模块注册表
    scoreboard objectives add VMR dummy
    #版本
    scoreboard objectives add VMVA dummy
    scoreboard objectives add VMVB dummy
    scoreboard objectives add VMVC dummy
    #强制加载模块相关
        #uid
        scoreboard objectives add uid dummy
        scoreboard objectives add xid dummy
        scoreboard objectives add abid dummy
        scoreboard objectives add uuid0 dummy
        scoreboard objectives add uuid1 dummy
        scoreboard objectives add uuid2 dummy
        scoreboard objectives add uuid3 dummy
        #基础触发器
        scoreboard objectives add tri.pl.died deathCount
        scoreboard objectives add tri.pl.leave_game minecraft.custom:minecraft.leave_game
        scoreboard objectives add tri.pl.time_since_death minecraft.custom:minecraft.time_since_death
        #常用
        team add pl_raycast.point ""
        scoreboard objectives add num dummy
        execute unless score gnr.num VMR matches 1.. run function vdc:built_in/gnr/constant/number
        # 寻回
        scoreboard objectives add vdc.rtvr.pos.x dummy
        scoreboard objectives add vdc.rtvr.pos.y dummy
        scoreboard objectives add vdc.rtvr.pos.z dummy
        scoreboard objectives add vdc.rtvr.plan dummy
    #基本记分板
    scoreboard objectives add _ dummy
    scoreboard objectives add gamerule dummy
    scoreboard objectives add health health
##配置
    scoreboard players set VDC_BP DPR 1