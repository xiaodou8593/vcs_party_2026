function _inv:clear/equip
$data modify storage _ List set from storage vdc:pllib 0[{uid:$(uid)}].Inv[0].$(eq)
scoreboard players set @s inv.operating 1
    #
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage _ List[0]
    item replace entity @s armor.feet from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage _ List[1]
    item replace entity @s armor.legs from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage _ List[2]
    item replace entity @s armor.chest from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage _ List[3]
    item replace entity @s armor.head from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage _ List[4]
    item replace entity @s weapon.offhand from entity 0-0-0-0-3 contents

scoreboard players set @s inv.operating 0