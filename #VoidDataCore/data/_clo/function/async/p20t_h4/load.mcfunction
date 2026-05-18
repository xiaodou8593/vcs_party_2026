# 取余
scoreboard players operation load _ = time sys
scoreboard players operation load _ %= 20 num
    # 调余: 时刻不为 5 的倍数时缓步载入。
    scoreboard players operation load _ = time sys
    scoreboard players operation load _ %= 5 num
        execute if score load _ matches 1 run return run schedule function _clo:async/p20t_h4/load 4t
        execute if score load _ matches 2 run return run schedule function _clo:async/p20t_h4/load 3t
        execute if score load _ matches 3 run return run schedule function _clo:async/p20t_h4/load 2t
        execute if score load _ matches 4 run return run return run schedule function _clo:async/p20t_h4/load 1t
    ## 载入
    #
    execute if score load _ matches 0 run schedule function _clo:async/p20t_h4/ph1 5t
    execute if score load _ matches 0 run schedule function _clo:async/p20t_h4/ph2 10t
    execute if score load _ matches 0 run schedule function _clo:async/p20t_h4/ph3 15t
    execute if score load _ matches 0 run return run schedule function _clo:async/p20t_h4/ph0 20t
    #
    execute if score load _ matches 5 run schedule function _clo:async/p20t_h4/ph1 20t
    execute if score load _ matches 5 run schedule function _clo:async/p20t_h4/ph2 5t
    execute if score load _ matches 5 run schedule function _clo:async/p20t_h4/ph3 10t
    execute if score load _ matches 5 run return run schedule function _clo:async/p20t_h4/ph0 15t
    #
    execute if score load _ matches 10 run schedule function _clo:async/p20t_h4/ph1 15t
    execute if score load _ matches 10 run schedule function _clo:async/p20t_h4/ph2 20t
    execute if score load _ matches 10 run schedule function _clo:async/p20t_h4/ph3 5t
    execute if score load _ matches 10 run return run schedule function _clo:async/p20t_h4/ph0 10t
    #
    execute if score load _ matches 15 run schedule function _clo:async/p20t_h4/ph1 10t
    execute if score load _ matches 15 run schedule function _clo:async/p20t_h4/ph2 15t
    execute if score load _ matches 15 run schedule function _clo:async/p20t_h4/ph3 20t
    execute if score load _ matches 15 run return run schedule function _clo:async/p20t_h4/ph0 5t
