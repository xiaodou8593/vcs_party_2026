# 取余
scoreboard players operation load _ = time sys
scoreboard players operation load _ %= 3 num
    ## 载入
    #
    execute if score load _ matches 0 run schedule function _clo:async/p3t/ph1 1t
    execute if score load _ matches 0 run schedule function _clo:async/p3t/ph2 2t
    execute if score load _ matches 0 run return run schedule function _clo:async/p3t/ph0 3t
    #
    execute if score load _ matches 1 run schedule function _clo:async/p3t/ph1 3t
    execute if score load _ matches 1 run schedule function _clo:async/p3t/ph2 1t
    execute if score load _ matches 1 run return run schedule function _clo:async/p3t/ph0 2t
    #
    execute if score load _ matches 2 run schedule function _clo:async/p3t/ph1 2t
    execute if score load _ matches 2 run schedule function _clo:async/p3t/ph2 3t
    execute if score load _ matches 2 run schedule function _clo:async/p3t/ph0 1t