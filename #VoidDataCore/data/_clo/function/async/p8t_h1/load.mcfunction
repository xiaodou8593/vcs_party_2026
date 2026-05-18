# 取余
scoreboard players operation load _ = time sys
scoreboard players operation load _ %= 8 num
# 调余: 时刻为奇时下一刻再载入
scoreboard players operation load _ %= 2 num
    execute if score load _ matches 1 run return run schedule function _clo:async/p8t_h1/load 1t
    ## 载入
    #
    execute if score load _ matches 0 run schedule function _clo:async/p8t_h1/ph1 2t
    execute if score load _ matches 0 run schedule function _clo:async/p8t_h1/ph2 4t
    execute if score load _ matches 0 run schedule function _clo:async/p8t_h1/ph3 6t
    execute if score load _ matches 0 run return run schedule function _clo:async/p8t_h1/ph0 8t
    #
    execute if score load _ matches 2 run schedule function _clo:async/p8t_h1/ph1 8t
    execute if score load _ matches 2 run schedule function _clo:async/p8t_h1/ph2 2t
    execute if score load _ matches 2 run schedule function _clo:async/p8t_h1/ph3 4t
    execute if score load _ matches 2 run return run schedule function _clo:async/p8t_h1/ph0 6t
    #
    execute if score load _ matches 4 run schedule function _clo:async/p8t_h1/ph1 6t
    execute if score load _ matches 4 run schedule function _clo:async/p8t_h1/ph2 8t
    execute if score load _ matches 4 run schedule function _clo:async/p8t_h1/ph3 2t
    execute if score load _ matches 4 run return run schedule function _clo:async/p8t_h1/ph0 4t
    #
    execute if score load _ matches 6 run schedule function _clo:async/p8t_h1/ph1 4t
    execute if score load _ matches 6 run schedule function _clo:async/p8t_h1/ph2 6t
    execute if score load _ matches 6 run schedule function _clo:async/p8t_h1/ph3 8t
    execute if score load _ matches 6 run return run schedule function _clo:async/p8t_h1/ph0 2t