# 取余
scoreboard players operation load _ = time sys
scoreboard players operation load _ %= 16 num
    # 调余: 时刻不为 4 的倍数时缓步载入。
    scoreboard players operation load _ = time sys
    scoreboard players operation load _ %= 4 num
        execute if score load _ matches 1 run return run schedule function _clo:async/p16t_h3/load 3t
        execute if score load _ matches 2 run return run schedule function _clo:async/p16t_h3/load 2t
        execute if score load _ matches 3 run return run schedule function _clo:async/p16t_h3/load 1t
    ## 载入
    #
    execute if score load _ matches 0 run schedule function _clo:async/p16t_h3/ph1 4t
    execute if score load _ matches 0 run schedule function _clo:async/p16t_h3/ph2 8t
    execute if score load _ matches 0 run schedule function _clo:async/p16t_h3/ph3 12t
    execute if score load _ matches 0 run return run schedule function _clo:async/p16t_h3/ph0 16t
    #
    execute if score load _ matches 4 run schedule function _clo:async/p16t_h3/ph1 16t
    execute if score load _ matches 4 run schedule function _clo:async/p16t_h3/ph2 4t
    execute if score load _ matches 4 run schedule function _clo:async/p16t_h3/ph3 8t
    execute if score load _ matches 4 run return run schedule function _clo:async/p16t_h3/ph0 12t
    #
    execute if score load _ matches 8 run schedule function _clo:async/p16t_h3/ph1 12t
    execute if score load _ matches 8 run schedule function _clo:async/p16t_h3/ph2 16t
    execute if score load _ matches 8 run schedule function _clo:async/p16t_h3/ph3 4t
    execute if score load _ matches 8 run return run schedule function _clo:async/p16t_h3/ph0 8t
    #
    execute if score load _ matches 12 run schedule function _clo:async/p16t_h3/ph1 8t
    execute if score load _ matches 12 run schedule function _clo:async/p16t_h3/ph2 12t
    execute if score load _ matches 12 run schedule function _clo:async/p16t_h3/ph3 16t
    execute if score load _ matches 12 run schedule function _clo:async/p16t_h3/ph0 4t