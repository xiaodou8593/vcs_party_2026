function _inv:clear/equip
$data modify storage vdc:inv 0 set from storage vdc:pllib 0[{uid:$(uid)}].Inv[0]
scoreboard players set @s inv.operating 1
    #
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Equip[0]
    item replace entity @s armor.feet from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Equip[1]
    item replace entity @s armor.legs from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Equip[2]
    item replace entity @s armor.chest from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Equip[3]
    item replace entity @s armor.head from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Equip[4]
    item replace entity @s weapon.offhand from entity 0-0-0-0-3 contents

scoreboard players set @s inv.operating 0
scoreboard players set @s inv.part.equip 0