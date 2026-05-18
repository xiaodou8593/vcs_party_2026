##初始化
execute unless score clo VMR matches -2147483648..2147483647 run function _clo:ctrl/init
execute if score clo VMR matches -2147483648..2147483647 run function _clo:async/p4t/load
##启动循环
schedule function _clo:tick 1t