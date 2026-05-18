##
#
    #
    #scoreboard players remove @s clo.order.mission_count 1
    execute if data storage _ clo.action{exe:"cmd"} run return run function _clo:order/exe/cmd
    execute if data storage _ clo.action{exe:"interpret"} run return run function _clo:order/exe/interpret
    #execute if data storage _ clo.action{exe:"cmds"} run function _clo:order/exe/cmds