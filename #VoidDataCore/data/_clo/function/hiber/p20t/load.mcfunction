# 取余
scoreboard players operation load _ = time sys
scoreboard players operation load _ %= 20 num
    ## 载入
    #----------------------------------------------------------------------------0
    execute if score load _ matches 19 run return run schedule function _clo:hiber/p20t/wake 1t
    execute if score load _ matches 18 run return run schedule function _clo:hiber/p20t/wake 2t
    execute if score load _ matches 17 run return run schedule function _clo:hiber/p20t/wake 3t
    execute if score load _ matches 16 run return run schedule function _clo:hiber/p20t/wake 4t
    execute if score load _ matches 15 run return run schedule function _clo:hiber/p20t/wake 5t
    execute if score load _ matches 14 run return run schedule function _clo:hiber/p20t/wake 6t
    execute if score load _ matches 13 run return run schedule function _clo:hiber/p20t/wake 7t
    execute if score load _ matches 12 run return run schedule function _clo:hiber/p20t/wake 8t
    execute if score load _ matches 11 run return run schedule function _clo:hiber/p20t/wake 9t
    execute if score load _ matches 10 run return run schedule function _clo:hiber/p20t/wake 10t
    execute if score load _ matches 9 run return run schedule function _clo:hiber/p20t/wake 11t
    execute if score load _ matches 8 run return run schedule function _clo:hiber/p20t/wake 12t
    execute if score load _ matches 7 run return run schedule function _clo:hiber/p20t/wake 13t
    execute if score load _ matches 6 run return run schedule function _clo:hiber/p20t/wake 14t
    execute if score load _ matches 5 run return run schedule function _clo:hiber/p20t/wake 15t
    execute if score load _ matches 4 run return run schedule function _clo:hiber/p20t/wake 16t
    execute if score load _ matches 3 run return run schedule function _clo:hiber/p20t/wake 17t
    execute if score load _ matches 2 run return run schedule function _clo:hiber/p20t/wake 18t
    execute if score load _ matches 1 run return run schedule function _clo:hiber/p20t/wake 19t
    execute if score load _ matches 0 run schedule function _clo:hiber/p20t/wake 20t