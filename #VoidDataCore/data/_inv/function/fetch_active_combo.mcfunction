# 保险
data modify storage _ combination set value {bp:"Backpack",hb:"Hotbar",eq:"Equip",ed:"Ender"}
#
execute store result storage _ id int 1 run scoreboard players get @s inv.combo
execute unless score @s inv.combo matches ..-1 run return run function _inv:m.fetch_combination with storage _
    # else
    execute store result storage _ uid int 1 run scoreboard players get @s inv.combo
    function _inv:m.fetch_active_combo with storage _