# 取余
scoreboard players operation load _ = time sys
scoreboard players operation load _ %= 5 num
    ## 载入
    #
    execute if score load _ matches 0 run return run schedule function _clo:hiber/p5t/wake 5t
    execute if score load _ matches 1 run return run schedule function _clo:hiber/p5t/wake 4t
    execute if score load _ matches 2 run return run schedule function _clo:hiber/p5t/wake 3t
    execute if score load _ matches 3 run return run schedule function _clo:hiber/p5t/wake 2t
    execute if score load _ matches 4 run schedule function _clo:hiber/p5t/wake 1t