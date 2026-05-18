function _inv:clear/enderchest
$data modify storage vdc:inv 0 set from storage vdc:pllib 0[{uid:$(uid)}].Inv[0]
scoreboard players set @s inv.operating 1
    #
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Ender[{Slot:0b}]
    item replace entity @s enderchest.0 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Ender[{Slot:1b}]
    item replace entity @s enderchest.1 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Ender[{Slot:2b}]
    item replace entity @s enderchest.2 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Ender[{Slot:3b}]
    item replace entity @s enderchest.3 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Ender[{Slot:4b}]
    item replace entity @s enderchest.4 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Ender[{Slot:5b}]
    item replace entity @s enderchest.5 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Ender[{Slot:6b}]
    item replace entity @s enderchest.6 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Ender[{Slot:7b}]
    item replace entity @s enderchest.7 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Ender[{Slot:8b}]
    item replace entity @s enderchest.8 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Ender[{Slot:9b}]
    item replace entity @s enderchest.9 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Ender[{Slot:10b}]
    item replace entity @s enderchest.10 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Ender[{Slot:11b}]
    item replace entity @s enderchest.11 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Ender[{Slot:12b}]
    item replace entity @s enderchest.12 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Ender[{Slot:13b}]
    item replace entity @s enderchest.13 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Ender[{Slot:14b}]
    item replace entity @s enderchest.14 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Ender[{Slot:15b}]
    item replace entity @s enderchest.15 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Ender[{Slot:16b}]
    item replace entity @s enderchest.16 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Ender[{Slot:17b}]
    item replace entity @s enderchest.17 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Ender[{Slot:18b}]
    item replace entity @s enderchest.18 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Ender[{Slot:19b}]
    item replace entity @s enderchest.19 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Ender[{Slot:20b}]
    item replace entity @s enderchest.20 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Ender[{Slot:21b}]
    item replace entity @s enderchest.21 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Ender[{Slot:22b}]
    item replace entity @s enderchest.22 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Ender[{Slot:23b}]
    item replace entity @s enderchest.23 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Ender[{Slot:24b}]
    item replace entity @s enderchest.24 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Ender[{Slot:25b}]
    item replace entity @s enderchest.25 from entity 0-0-0-0-3 contents
    data remove entity 0-0-0-0-3 item
    data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Ender[{Slot:26b}]
    item replace entity @s enderchest.26 from entity 0-0-0-0-3 contents

scoreboard players set @s inv.operating 0
scoreboard players set @s inv.part.ender 0