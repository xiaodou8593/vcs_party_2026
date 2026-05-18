function _inv:clear/hotbar
function _inv:fetch
    #
    scoreboard players set @s inv.operating 1
        data remove entity 0-0-0-0-3 item
        data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Hotbar[{Slot:0b}]
        item replace entity @s hotbar.0 from entity 0-0-0-0-3 contents
        data remove entity 0-0-0-0-3 item
        data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Hotbar[{Slot:1b}]
        item replace entity @s hotbar.1 from entity 0-0-0-0-3 contents
        data remove entity 0-0-0-0-3 item
        data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Hotbar[{Slot:2b}]
        item replace entity @s hotbar.2 from entity 0-0-0-0-3 contents
        data remove entity 0-0-0-0-3 item
        data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Hotbar[{Slot:3b}]
        item replace entity @s hotbar.3 from entity 0-0-0-0-3 contents
        data remove entity 0-0-0-0-3 item
        data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Hotbar[{Slot:4b}]
        item replace entity @s hotbar.4 from entity 0-0-0-0-3 contents
        data remove entity 0-0-0-0-3 item
        data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Hotbar[{Slot:5b}]
        item replace entity @s hotbar.5 from entity 0-0-0-0-3 contents
        data remove entity 0-0-0-0-3 item
        data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Hotbar[{Slot:6b}]
        item replace entity @s hotbar.6 from entity 0-0-0-0-3 contents
        data remove entity 0-0-0-0-3 item
        data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Hotbar[{Slot:7b}]
        item replace entity @s hotbar.7 from entity 0-0-0-0-3 contents
        data remove entity 0-0-0-0-3 item
        data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Hotbar[{Slot:8b}]
        item replace entity @s hotbar.8 from entity 0-0-0-0-3 contents
        data remove entity 0-0-0-0-3 item
        data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Hotbar[{Slot:-106b}]
        item replace entity @s weapon.offhand from entity 0-0-0-0-3 contents
    #
    scoreboard players set @s inv.operating 0
#say renewed

scoreboard players set @s inv.part.hotbar 0