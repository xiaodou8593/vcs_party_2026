# 取余
scoreboard players operation load _ = time sys
scoreboard players operation load _ %= 100 num
# 调余
    execute if score load _ matches 0..19 run return run schedule function _clo:hiber/p3s/load 80t
    execute if score load _ matches 20..39 run return run schedule function _clo:hiber/p3s/load 60t
    execute if score load _ matches 40..59 run return run schedule function _clo:hiber/p3s/load 40t
    execute if score load _ matches 60..79 run return run schedule function _clo:hiber/p3s/load 20t
    ## 载入
    #-----------------------------------------------------------------------------0
    execute if score load _ matches 99 run return run schedule function _clo:hiber/p5s/wake 1t
    execute if score load _ matches 98 run return run schedule function _clo:hiber/p5s/wake 2t
    execute if score load _ matches 97 run return run schedule function _clo:hiber/p5s/wake 3t
    execute if score load _ matches 96 run return run schedule function _clo:hiber/p5s/wake 4t
    execute if score load _ matches 95 run return run schedule function _clo:hiber/p5s/wake 5t
    execute if score load _ matches 94 run return run schedule function _clo:hiber/p5s/wake 6t
    execute if score load _ matches 93 run return run schedule function _clo:hiber/p5s/wake 7t
    execute if score load _ matches 92 run return run schedule function _clo:hiber/p5s/wake 8t
    execute if score load _ matches 91 run return run schedule function _clo:hiber/p5s/wake 9t
    execute if score load _ matches 90 run return run schedule function _clo:hiber/p5s/wake 10t
    execute if score load _ matches 89 run return run schedule function _clo:hiber/p5s/wake 11t
    execute if score load _ matches 88 run return run schedule function _clo:hiber/p5s/wake 12t
    execute if score load _ matches 87 run return run schedule function _clo:hiber/p5s/wake 13t
    execute if score load _ matches 86 run return run schedule function _clo:hiber/p5s/wake 14t
    execute if score load _ matches 85 run return run schedule function _clo:hiber/p5s/wake 15t
    execute if score load _ matches 84 run return run schedule function _clo:hiber/p5s/wake 16t
    execute if score load _ matches 83 run return run schedule function _clo:hiber/p5s/wake 17t
    execute if score load _ matches 82 run return run schedule function _clo:hiber/p5s/wake 18t
    execute if score load _ matches 81 run return run schedule function _clo:hiber/p5s/wake 19t
    execute if score load _ matches 80 run schedule function _clo:hiber/p5s/wake 20t