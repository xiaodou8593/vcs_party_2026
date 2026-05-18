# 取余
scoreboard players operation load _ = time sys
scoreboard players operation load _ %= 60 num
# 调余
    execute if score load _ matches 0..19 run return run schedule function _clo:hiber/p3s/load 40t
    execute if score load _ matches 20..39 run return run schedule function _clo:hiber/p3s/load 20t
    ## 载入
    #----------------------------------------------------------------------------0
    execute if score load _ matches 59 run return run schedule function _clo:hiber/p3s/wake 1t
    execute if score load _ matches 58 run return run schedule function _clo:hiber/p3s/wake 2t
    execute if score load _ matches 57 run return run schedule function _clo:hiber/p3s/wake 3t
    execute if score load _ matches 56 run return run schedule function _clo:hiber/p3s/wake 4t
    execute if score load _ matches 55 run return run schedule function _clo:hiber/p3s/wake 5t
    execute if score load _ matches 54 run return run schedule function _clo:hiber/p3s/wake 6t
    execute if score load _ matches 53 run return run schedule function _clo:hiber/p3s/wake 7t
    execute if score load _ matches 52 run return run schedule function _clo:hiber/p3s/wake 8t
    execute if score load _ matches 51 run return run schedule function _clo:hiber/p3s/wake 9t
    execute if score load _ matches 50 run return run schedule function _clo:hiber/p3s/wake 10t
    execute if score load _ matches 49 run return run schedule function _clo:hiber/p3s/wake 11t
    execute if score load _ matches 48 run return run schedule function _clo:hiber/p3s/wake 12t
    execute if score load _ matches 47 run return run schedule function _clo:hiber/p3s/wake 13t
    execute if score load _ matches 46 run return run schedule function _clo:hiber/p3s/wake 14t
    execute if score load _ matches 45 run return run schedule function _clo:hiber/p3s/wake 15t
    execute if score load _ matches 44 run return run schedule function _clo:hiber/p3s/wake 16t
    execute if score load _ matches 43 run return run schedule function _clo:hiber/p3s/wake 17t
    execute if score load _ matches 42 run return run schedule function _clo:hiber/p3s/wake 18t
    execute if score load _ matches 41 run return run schedule function _clo:hiber/p3s/wake 19t
    execute if score load _ matches 40 run schedule function _clo:hiber/p3s/wake 20t