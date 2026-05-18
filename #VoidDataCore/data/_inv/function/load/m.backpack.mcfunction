function _inv:clear/backpack
$data modify storage _ List set from storage vdc:pllib 0[{uid:$(uid)}].Inv[0].$(bp)
scoreboard players set @s inv.operating 1
    #
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage _ List[{Slot:9b}]
    item replace entity @s inventory.0 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage _ List[{Slot:10b}]
    item replace entity @s inventory.1 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage _ List[{Slot:11b}]
    item replace entity @s inventory.2 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage _ List[{Slot:12b}]
    item replace entity @s inventory.3 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage _ List[{Slot:13b}]
    item replace entity @s inventory.4 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage _ List[{Slot:14b}]
    item replace entity @s inventory.5 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage _ List[{Slot:15b}]
    item replace entity @s inventory.6 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage _ List[{Slot:16b}]
    item replace entity @s inventory.7 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage _ List[{Slot:17b}]
    item replace entity @s inventory.8 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage _ List[{Slot:18b}]
    item replace entity @s inventory.9 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage _ List[{Slot:19b}]
    item replace entity @s inventory.10 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage _ List[{Slot:20b}]
    item replace entity @s inventory.11 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage _ List[{Slot:21b}]
    item replace entity @s inventory.12 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage _ List[{Slot:22b}]
    item replace entity @s inventory.13 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage _ List[{Slot:23b}]
    item replace entity @s inventory.14 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage _ List[{Slot:24b}]
    item replace entity @s inventory.15 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage _ List[{Slot:25b}]
    item replace entity @s inventory.16 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage _ List[{Slot:26b}]
    item replace entity @s inventory.17 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage _ List[{Slot:27b}]
    item replace entity @s inventory.18 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage _ List[{Slot:28b}]
    item replace entity @s inventory.19 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage _ List[{Slot:29b}]
    item replace entity @s inventory.20 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage _ List[{Slot:30b}]
    item replace entity @s inventory.21 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage _ List[{Slot:31b}]
    item replace entity @s inventory.22 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage _ List[{Slot:32b}]
    item replace entity @s inventory.23 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage _ List[{Slot:33b}]
    item replace entity @s inventory.24 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage _ List[{Slot:34b}]
    item replace entity @s inventory.25 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage _ List[{Slot:35b}]
    item replace entity @s inventory.26 from entity 0-0-0-0-3 contents

scoreboard players set @s inv.operating 0