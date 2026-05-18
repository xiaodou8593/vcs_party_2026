# 取余
scoreboard players operation load _ = time sys
scoreboard players operation load _ %= 200 num
# 调余
    execute if score load _ matches 0..19 run return run schedule function _clo:hiber/p10s/load 180t
    execute if score load _ matches 20..39 run return run schedule function _clo:hiber/p10s/load 160t
    execute if score load _ matches 40..59 run return run schedule function _clo:hiber/p10s/load 140t
    execute if score load _ matches 60..79 run return run schedule function _clo:hiber/p10s/load 120t
    execute if score load _ matches 80..99 run return run schedule function _clo:hiber/p10s/load 100t
    execute if score load _ matches 100..119 run return run schedule function _clo:hiber/p10s/load 80t
    execute if score load _ matches 120..139 run return run schedule function _clo:hiber/p10s/load 60t
    execute if score load _ matches 140..159 run return run schedule function _clo:hiber/p10s/load 40t
    execute if score load _ matches 160..179 run return run schedule function _clo:hiber/p10s/load 20t
    ## 载入
    execute if score load _ matches 0 run function _clo:hiber/p10s/wake
    #-----------------------------------------------------------------------------0
    execute if score load _ matches 0 run return run schedule function _clo:hiber/p10s/wake 1t
    execute if score load _ matches 0 run return run schedule function _clo:hiber/p10s/wake 2t
    execute if score load _ matches 0 run return run schedule function _clo:hiber/p10s/wake 3t
    execute if score load _ matches 0 run return run schedule function _clo:hiber/p10s/wake 4t
    execute if score load _ matches 0 run return run schedule function _clo:hiber/p10s/wake 5t
    execute if score load _ matches 0 run return run schedule function _clo:hiber/p10s/wake 6t
    execute if score load _ matches 0 run return run schedule function _clo:hiber/p10s/wake 7t
    execute if score load _ matches 0 run return run schedule function _clo:hiber/p10s/wake 8t
    execute if score load _ matches 0 run return run schedule function _clo:hiber/p10s/wake 9t
    execute if score load _ matches 0 run return run schedule function _clo:hiber/p10s/wake 10t
    execute if score load _ matches 0 run return run schedule function _clo:hiber/p10s/wake 11t
    execute if score load _ matches 0 run return run schedule function _clo:hiber/p10s/wake 12t
    execute if score load _ matches 0 run return run schedule function _clo:hiber/p10s/wake 13t
    execute if score load _ matches 0 run return run schedule function _clo:hiber/p10s/wake 14t
    execute if score load _ matches 0 run return run schedule function _clo:hiber/p10s/wake 15t
    execute if score load _ matches 0 run return run schedule function _clo:hiber/p10s/wake 16t
    execute if score load _ matches 0 run return run schedule function _clo:hiber/p10s/wake 17t
    execute if score load _ matches 0 run return run schedule function _clo:hiber/p10s/wake 18t
    execute if score load _ matches 0 run return run schedule function _clo:hiber/p10s/wake 19t
    execute if score load _ matches 0 run schedule function _clo:hiber/p10s/wake 20t