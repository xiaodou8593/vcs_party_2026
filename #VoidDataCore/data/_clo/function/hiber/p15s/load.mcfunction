# 取余
scoreboard players operation load _ = time sys
scoreboard players operation load _ %= 300 num
# 调余
    execute if score load _ matches 0..19 run return run schedule function _clo:hiber/p15s/load 14s
    execute if score load _ matches 20..39 run return run schedule function _clo:hiber/p15s/load 13s
    execute if score load _ matches 40..59 run return run schedule function _clo:hiber/p15s/load 12s
    execute if score load _ matches 60..79 run return run schedule function _clo:hiber/p15s/load 11s
    execute if score load _ matches 80..99 run return run schedule function _clo:hiber/p15s/load 10s
    execute if score load _ matches 100..119 run return run schedule function _clo:hiber/p15s/load 9s
    execute if score load _ matches 120..139 run return run schedule function _clo:hiber/p15s/load 8s
    execute if score load _ matches 140..159 run return run schedule function _clo:hiber/p15s/load 7s
    execute if score load _ matches 160..179 run return run schedule function _clo:hiber/p15s/load 6s
    execute if score load _ matches 180..199 run return run schedule function _clo:hiber/p15s/load 5s
    execute if score load _ matches 200..219 run return run schedule function _clo:hiber/p15s/load 4s
    execute if score load _ matches 220..239 run return run schedule function _clo:hiber/p15s/load 3s
    execute if score load _ matches 240..259 run return run schedule function _clo:hiber/p15s/load 2s
    execute if score load _ matches 260..279 run return run schedule function _clo:hiber/p15s/load 1s
    ## 载入
    execute if score load _ matches 0 run function _clo:hiber/p15s/wake
    #-----------------------------------------------------------------------------0
    execute if score load _ matches 0 run return run schedule function _clo:hiber/p15s/wake 1t
    execute if score load _ matches 0 run return run schedule function _clo:hiber/p15s/wake 2t
    execute if score load _ matches 0 run return run schedule function _clo:hiber/p15s/wake 3t
    execute if score load _ matches 0 run return run schedule function _clo:hiber/p15s/wake 4t
    execute if score load _ matches 0 run return run schedule function _clo:hiber/p15s/wake 5t
    execute if score load _ matches 0 run return run schedule function _clo:hiber/p15s/wake 6t
    execute if score load _ matches 0 run return run schedule function _clo:hiber/p15s/wake 7t
    execute if score load _ matches 0 run return run schedule function _clo:hiber/p15s/wake 8t
    execute if score load _ matches 0 run return run schedule function _clo:hiber/p15s/wake 9t
    execute if score load _ matches 0 run return run schedule function _clo:hiber/p15s/wake 10t
    execute if score load _ matches 0 run return run schedule function _clo:hiber/p15s/wake 11t
    execute if score load _ matches 0 run return run schedule function _clo:hiber/p15s/wake 12t
    execute if score load _ matches 0 run return run schedule function _clo:hiber/p15s/wake 13t
    execute if score load _ matches 0 run return run schedule function _clo:hiber/p15s/wake 14t
    execute if score load _ matches 0 run return run schedule function _clo:hiber/p15s/wake 15t
    execute if score load _ matches 0 run return run schedule function _clo:hiber/p15s/wake 16t
    execute if score load _ matches 0 run return run schedule function _clo:hiber/p15s/wake 17t
    execute if score load _ matches 0 run return run schedule function _clo:hiber/p15s/wake 18t
    execute if score load _ matches 0 run return run schedule function _clo:hiber/p15s/wake 19t
    execute if score load _ matches 0 run schedule function _clo:hiber/p15s/wake 20t