scoreboard players reset @s inv.tracing
scoreboard players reset @s inv.trace.disabled
function _inv:trace/tag_clear
tag @s remove _inv.trace.holding
tag @s remove _inv.tracing
tag @s remove _inv.tracing.cursor
execute store result storage _ uid int 1 run scoreboard players get @s uid
function _inv:trace/_stop.clear_buffer with storage _