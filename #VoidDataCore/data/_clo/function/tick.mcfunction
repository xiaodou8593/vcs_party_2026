#execute store result score time SYS

execute as @e[scores={clo.order.hiber=1..}] run function _clo:order/lost/wake
schedule function _clo:tick 1t