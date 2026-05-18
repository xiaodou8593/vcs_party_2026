# 取余
scoreboard players operation load _ = time sys
scoreboard players operation load _ %= 4 num
    ## 载入
    #
    execute if score load _ matches 0 run schedule function _clo:async/p4t/ph1 1t
    execute if score load _ matches 0 run schedule function _clo:async/p4t/ph2 2t
    execute if score load _ matches 0 run schedule function _clo:async/p4t/ph3 3t
    execute if score load _ matches 0 run return run schedule function _clo:async/p4t/ph0 4t
    #
    execute if score load _ matches 1 run schedule function _clo:async/p4t/ph1 4t
    execute if score load _ matches 1 run schedule function _clo:async/p4t/ph2 1t
    execute if score load _ matches 1 run schedule function _clo:async/p4t/ph3 2t
    execute if score load _ matches 1 run return run schedule function _clo:async/p4t/ph0 3t
    #
    execute if score load _ matches 2 run schedule function _clo:async/p4t/ph1 3t
    execute if score load _ matches 2 run schedule function _clo:async/p4t/ph2 4t
    execute if score load _ matches 2 run schedule function _clo:async/p4t/ph3 1t
    execute if score load _ matches 2 run return run schedule function _clo:async/p4t/ph0 2t
    #
    execute if score load _ matches 3 run schedule function _clo:async/p4t/ph1 2t
    execute if score load _ matches 3 run schedule function _clo:async/p4t/ph2 3t
    execute if score load _ matches 3 run schedule function _clo:async/p4t/ph3 4t
    execute if score load _ matches 3 run schedule function _clo:async/p4t/ph0 1t