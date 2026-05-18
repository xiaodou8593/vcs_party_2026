# 取余
scoreboard players operation load _ = time sys
scoreboard players operation load _ %= 2 num
    ## 载入
    #
    execute if score load _ matches 0 run schedule function _clo:async/p3t/ph1 1t
    execute if score load _ matches 0 run return run schedule function _clo:async/p3t/ph0 2t
    #
    execute if score load _ matches 1 run schedule function _clo:async/p3t/ph1 2t
    execute if score load _ matches 1 run schedule function _clo:async/p3t/ph0 1t