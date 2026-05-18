# 取余
scoreboard players operation load _ = time sys
scoreboard players operation load _ %= 3 num
    ## 载入
    #
    execute if score load _ matches 0 run return run schedule function _clo:hiber/p3t/wake 3t
    execute if score load _ matches 1 run return run schedule function _clo:hiber/p3t/wake 2t
    execute if score load _ matches 2 run schedule function _clo:hiber/p3t/wake 1t