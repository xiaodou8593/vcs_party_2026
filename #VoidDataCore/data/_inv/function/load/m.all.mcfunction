data remove storage vdc:inv 1
$data modify storage vdc:inv 1.Backpack set from storage vdc:pllib 0[{uid:$(uid)}].Inv[0].$(bp)
$data modify storage vdc:inv 1.Hotbar set from storage vdc:pllib 0[{uid:$(uid)}].Inv[0].$(hb)
$data modify storage vdc:inv 1.Equip set from storage vdc:pllib 0[{uid:$(uid)}].Inv[0].$(eq)
$data modify storage vdc:inv 1.Ender set from storage vdc:pllib 0[{uid:$(uid)}].Inv[0].$(ed)

##
function _inv:clear/all
    #
    $data modify storage vdc:pllib 0[{uid:$(uid)}].Inv[0].active_combo set value {bp:$(bp), hb:$(hb), eq:$(eq), ed:$(ed)}
    #
    data modify storage _ Cplx set value {}
    execute store result storage _ Cplx.bp int 1 run scoreboard players get @s inv.part.backpack
    execute store result storage _ Cplx.hb int 1 run scoreboard players get @s inv.part.hotbar
    execute store result storage _ Cplx.eq int 1 run scoreboard players get @s inv.part.equip
    execute store result storage _ Cplx.ed int 1 run scoreboard players get @s inv.part.ender
        #
        $data modify storage vdc:pllib 0[{uid:$(uid)}].Inv[0].active_score set from storage _ Cplx


scoreboard players set @s inv.operating 1
    #
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Backpack[{Slot:9b}]
    item replace entity @s inventory.0 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Backpack[{Slot:10b}]
    item replace entity @s inventory.1 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Backpack[{Slot:11b}]
    item replace entity @s inventory.2 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Backpack[{Slot:12b}]
    item replace entity @s inventory.3 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Backpack[{Slot:13b}]
    item replace entity @s inventory.4 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Backpack[{Slot:14b}]
    item replace entity @s inventory.5 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Backpack[{Slot:15b}]
    item replace entity @s inventory.6 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Backpack[{Slot:16b}]
    item replace entity @s inventory.7 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Backpack[{Slot:17b}]
    item replace entity @s inventory.8 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Backpack[{Slot:18b}]
    item replace entity @s inventory.9 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Backpack[{Slot:19b}]
    item replace entity @s inventory.10 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Backpack[{Slot:20b}]
    item replace entity @s inventory.11 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Backpack[{Slot:21b}]
    item replace entity @s inventory.12 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Backpack[{Slot:22b}]
    item replace entity @s inventory.13 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Backpack[{Slot:23b}]
    item replace entity @s inventory.14 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Backpack[{Slot:24b}]
    item replace entity @s inventory.15 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Backpack[{Slot:25b}]
    item replace entity @s inventory.16 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Backpack[{Slot:26b}]
    item replace entity @s inventory.17 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Backpack[{Slot:27b}]
    item replace entity @s inventory.18 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Backpack[{Slot:28b}]
    item replace entity @s inventory.19 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Backpack[{Slot:29b}]
    item replace entity @s inventory.20 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Backpack[{Slot:30b}]
    item replace entity @s inventory.21 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Backpack[{Slot:31b}]
    item replace entity @s inventory.22 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Backpack[{Slot:32b}]
    item replace entity @s inventory.23 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Backpack[{Slot:33b}]
    item replace entity @s inventory.24 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Backpack[{Slot:34b}]
    item replace entity @s inventory.25 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Backpack[{Slot:35b}]
    item replace entity @s inventory.26 from entity 0-0-0-0-3 contents

    #
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Hotbar[{Slot:0b}]
    item replace entity @s hotbar.0 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Hotbar[{Slot:1b}]
    item replace entity @s hotbar.1 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Hotbar[{Slot:2b}]
    item replace entity @s hotbar.2 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Hotbar[{Slot:3b}]
    item replace entity @s hotbar.3 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Hotbar[{Slot:4b}]
    item replace entity @s hotbar.4 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Hotbar[{Slot:5b}]
    item replace entity @s hotbar.5 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Hotbar[{Slot:6b}]
    item replace entity @s hotbar.6 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Hotbar[{Slot:7b}]
    item replace entity @s hotbar.7 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Hotbar[{Slot:8b}]
    item replace entity @s hotbar.8 from entity 0-0-0-0-3 contents

    #
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Equip[0]
    item replace entity @s armor.feet from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Equip[1]
    item replace entity @s armor.legs from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Equip[2]
    item replace entity @s armor.chest from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Equip[3]
    item replace entity @s armor.head from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Equip[4]
    item replace entity @s weapon.offhand from entity 0-0-0-0-3 contents

    #
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Ender[{Slot:0b}]
    item replace entity @s enderchest.0 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Ender[{Slot:1b}]
    item replace entity @s enderchest.1 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Ender[{Slot:2b}]
    item replace entity @s enderchest.2 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Ender[{Slot:3b}]
    item replace entity @s enderchest.3 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Ender[{Slot:4b}]
    item replace entity @s enderchest.4 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Ender[{Slot:5b}]
    item replace entity @s enderchest.5 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Ender[{Slot:6b}]
    item replace entity @s enderchest.6 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Ender[{Slot:7b}]
    item replace entity @s enderchest.7 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Ender[{Slot:8b}]
    item replace entity @s enderchest.8 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Ender[{Slot:9b}]
    item replace entity @s enderchest.9 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Ender[{Slot:10b}]
    item replace entity @s enderchest.10 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Ender[{Slot:11b}]
    item replace entity @s enderchest.11 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Ender[{Slot:12b}]
    item replace entity @s enderchest.12 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Ender[{Slot:13b}]
    item replace entity @s enderchest.13 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Ender[{Slot:14b}]
    item replace entity @s enderchest.14 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Ender[{Slot:15b}]
    item replace entity @s enderchest.15 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Ender[{Slot:16b}]
    item replace entity @s enderchest.16 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Ender[{Slot:17b}]
    item replace entity @s enderchest.17 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Ender[{Slot:18b}]
    item replace entity @s enderchest.18 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Ender[{Slot:19b}]
    item replace entity @s enderchest.19 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Ender[{Slot:20b}]
    item replace entity @s enderchest.20 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Ender[{Slot:21b}]
    item replace entity @s enderchest.21 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Ender[{Slot:22b}]
    item replace entity @s enderchest.22 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Ender[{Slot:23b}]
    item replace entity @s enderchest.23 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Ender[{Slot:24b}]
    item replace entity @s enderchest.24 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Ender[{Slot:25b}]
    item replace entity @s enderchest.25 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Ender[{Slot:26b}]
    item replace entity @s enderchest.26 from entity 0-0-0-0-3 contents


scoreboard players set @s inv.operating 0
