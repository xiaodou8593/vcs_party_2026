function _inv:clear/hotbar
$data modify storage _ List set from storage vdc:pllib 0[{uid:$(uid)}].Inv[0].$(hb)
scoreboard players set @s inv.operating 1
    #
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage _ List[{Slot:0b}]
    item replace entity @s hotbar.0 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage _ List[{Slot:1b}]
    item replace entity @s hotbar.1 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage _ List[{Slot:2b}]
    item replace entity @s hotbar.2 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage _ List[{Slot:3b}]
    item replace entity @s hotbar.3 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage _ List[{Slot:4b}]
    item replace entity @s hotbar.4 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage _ List[{Slot:5b}]
    item replace entity @s hotbar.5 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage _ List[{Slot:6b}]
    item replace entity @s hotbar.6 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage _ List[{Slot:7b}]
    item replace entity @s hotbar.7 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage _ List[{Slot:8b}]
    item replace entity @s hotbar.8 from entity 0-0-0-0-3 contents

scoreboard players set @s inv.operating 0