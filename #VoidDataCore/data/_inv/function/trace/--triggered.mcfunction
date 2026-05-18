#function _inv:sort
execute store result storage _ uid int 1 run scoreboard players get @s uid
    scoreboard players set @s inv.trace.disabled 1
    function _inv:trace/contrast with storage _
    execute if entity @s[tag=_inv.trace.diff] run tag @s add _inv.trace.triggered
    
    ## 执行监控函数集
    # 上下文: uid, as-@s, at-@s, scb(@s,inv.operating), sto(_,diff),  sto(_,Record[])/*[0]=This, [1]=Last; [0] 是夹在这次触发之后，监控函数处理之前的信息*/
    # 监控函数内处理物品不用处理 重复触发 问题
    scoreboard players set @s inv.operating 1
        #
        function #_inv:tracer
        #
    function _inv:trace/tracer_renew with storage _
    scoreboard players set @s inv.operating 0
    #function _inv:trace/test
        advancement revoke @s only _inv:trace

#        say triggered
        function _inv:trace/tag_clear