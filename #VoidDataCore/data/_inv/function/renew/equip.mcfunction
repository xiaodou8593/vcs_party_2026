function _inv:clear/equip
function _inv:fetch
    scoreboard players set @s inv.operating 1
        #
        data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Equip[{Slot:100b}]
        item replace entity @s armor.feet from entity 0-0-0-0-3 contents
        #
        data remove entity 0-0-0-0-3 item
        data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Equip[{Slot:101b}]
        item replace entity @s armor.legs from entity 0-0-0-0-3 contents
        #
        data remove entity 0-0-0-0-3 item
        data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Equip[{Slot:102b}]
        item replace entity @s armor.chest from entity 0-0-0-0-3 contents
        #
        data remove entity 0-0-0-0-3 item
        data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Equip[{Slot:103b}]
        item replace entity @s armor.head from entity 0-0-0-0-3 contents
    scoreboard players set @s inv.operating 0
#say renewed

scoreboard players set @s inv.part.hotbar 0