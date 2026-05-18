##storage
data modify storage vdc:clo order set value []
##配置
    #模块注册
    scoreboard players set clo VMR 000000001
    scoreboard players set clo VMVA 0
    scoreboard players set clo VMVB 0
    scoreboard players set clo VMVC 1
##注册记分板
#scoreboard objectives add clo dummy
function _clo:async/p4t/load

##分数初始化
    # 参数
    #scoreboard players set clo. setting 3