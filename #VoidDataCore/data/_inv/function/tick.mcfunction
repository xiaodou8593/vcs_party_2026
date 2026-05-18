execute store result score keep_inventory gamerule run gamerule keepInventory
#
#execute as @a[tag=inv.fetch] run function _inv:fetch
execute as @a[tag=_inv.tracing] run function _inv:trace/pl_tick
schedule function _inv:tick 1t