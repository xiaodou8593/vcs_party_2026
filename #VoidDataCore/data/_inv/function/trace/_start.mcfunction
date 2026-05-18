scoreboard players set @s inv.tracing 1
scoreboard players add @s inv.operating 0
scoreboard players add @s inv.trace.disabled 0
tag @s add _inv.tracing
tag @s add _inv.tracing.cursor
execute store result storage _ uid int 1 run scoreboard players get @s uid
    function _inv:trace/update with storage _