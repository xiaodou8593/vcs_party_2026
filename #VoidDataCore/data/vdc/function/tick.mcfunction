##强制加载的内嵌模块
    function vdc:built_in/main

##系统参数
execute store result storage : time long 1 store result score time sys run time query gametime
execute store result score pl_count sys if entity @a

##Tick容器
execute as 0-0-0-0-3 run function #vdc:tick
