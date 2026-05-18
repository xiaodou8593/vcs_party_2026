###玩家初始化
execute as @a unless score @s _pllib.tag matches -2147483648..2147483647 run function _pllib:pl_init


## 列表检测
function _pllib:pllist/check

###循环
execute unless score pllib VMR matches ..0 run schedule function _pllib:tick 1t