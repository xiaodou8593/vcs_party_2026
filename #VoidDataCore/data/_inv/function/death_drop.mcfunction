execute store result storage _ uid int 1 run scoreboard players get @s uid
scoreboard players set @s inv.operating 1
    function _inv:inventory_drop with storage _
    function #_inv:drop with storage _
    function #_inv:after_drop with storage _
scoreboard players set @s inv.operating 0