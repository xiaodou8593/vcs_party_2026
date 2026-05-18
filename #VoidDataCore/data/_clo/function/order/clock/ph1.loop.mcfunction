data modify storage _ clo.action set from storage vdc:clo order[0].mission[1][0]
data remove storage vdc:clo order[0].mission[1][0]
    #
    function _clo:order/exe/main
#
execute if data storage vdc:clo order[0].mission[1][0] run function _clo:order/clock/ph1.loop