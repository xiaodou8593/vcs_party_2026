function vdc:init
    ##世界实体
    forceload add 0 0 0 0
    execute unless entity 0-0-0-0-3 run summon item_display 0 0 0 {view_range:0f,UUID:[I;0,0,0,3],Tags:["sys","world_entity"]}
    execute unless entity 0-0-0-0-4 run summon ender_pearl 0 0 0 {NoGravity:1b,UUID:[I;0,0,0,4], Owner:[I;0,0,0,4],Tags:["sys","world_entity"]}
    ride 0-0-0-0-4 mount 0-0-0-0-3
    ##加载时钟模块
    function _clo:ctrl/load
    function _clo:hiber/p10t/load

    ##初始化临时数据
    data remove storage vdc:sys retriever-checked
    item replace entity @s contents with minecraft:oak_sign
#say 加载完毕