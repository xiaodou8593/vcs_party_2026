##初始化
execute unless score pllib VMR matches -2147483648..2147483647 run function _pllib:ctrl/init
##为没有注册空间的玩家注册
##启动循环
schedule function _pllib:tick 1t