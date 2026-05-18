data modify storage _ clo.action set from storage vdc:clo order[0].mission[2][0]
data remove storage vdc:clo order[0].mission[2][0]
    #
    function _clo:order/exe/main
#
execute if data storage vdc:clo order[0].mission[2][0] run function _clo:order/clock/ph2.loop