#
execute store result storage _ uid int 1 run scoreboard players get @s uid
execute if entity @s[tag=_inv.tracing.cursor,tag=!_inv.trace.triggered] run function _inv:trace/cursor_check with storage _