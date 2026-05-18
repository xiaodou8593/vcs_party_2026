    data remove entity 0-0-0-0-3 item
    scoreboard players set @s inv.operating 1
    #快捷栏
        execute if data storage vdc:inv 1.Inv[{Slot:0b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:0b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Inv[{Slot:0b}]
        execute if data storage vdc:inv 1.Inv[{Slot:0b}] run item replace entity @s hotbar.0 from entity 0-0-0-0-3 contents
        execute if data storage vdc:inv 1.Inv[{Slot:1b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:1b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Inv[{Slot:1b}]
        execute if data storage vdc:inv 1.Inv[{Slot:1b}] run item replace entity @s hotbar.1 from entity 0-0-0-0-3 contents
        execute if data storage vdc:inv 1.Inv[{Slot:2b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:2b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Inv[{Slot:2b}]
        execute if data storage vdc:inv 1.Inv[{Slot:2b}] run item replace entity @s hotbar.2 from entity 0-0-0-0-3 contents
        execute if data storage vdc:inv 1.Inv[{Slot:3b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:3b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Inv[{Slot:3b}]
        execute if data storage vdc:inv 1.Inv[{Slot:3b}] run item replace entity @s hotbar.3 from entity 0-0-0-0-3 contents
        execute if data storage vdc:inv 1.Inv[{Slot:4b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:4b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Inv[{Slot:4b}]
        execute if data storage vdc:inv 1.Inv[{Slot:4b}] run item replace entity @s hotbar.4 from entity 0-0-0-0-3 contents
        execute if data storage vdc:inv 1.Inv[{Slot:5b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:5b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Inv[{Slot:5b}]
        execute if data storage vdc:inv 1.Inv[{Slot:5b}] run item replace entity @s hotbar.5 from entity 0-0-0-0-3 contents
        execute if data storage vdc:inv 1.Inv[{Slot:6b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:6b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Inv[{Slot:6b}]
        execute if data storage vdc:inv 1.Inv[{Slot:6b}] run item replace entity @s hotbar.6 from entity 0-0-0-0-3 contents
        execute if data storage vdc:inv 1.Inv[{Slot:7b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:7b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Inv[{Slot:7b}]
        execute if data storage vdc:inv 1.Inv[{Slot:7b}] run item replace entity @s hotbar.7 from entity 0-0-0-0-3 contents
        execute if data storage vdc:inv 1.Inv[{Slot:8b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:8b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Inv[{Slot:8b}]
        execute if data storage vdc:inv 1.Inv[{Slot:8b}] run item replace entity @s hotbar.8 from entity 0-0-0-0-3 contents
        execute if data storage vdc:inv 1.Inv[{Slot:-106b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:-106b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Inv[{Slot:-106b}]
        execute if data storage vdc:inv 1.Inv[{Slot:-106b}] run item replace entity @s weapon.offhand from entity 0-0-0-0-3 contents


    #背包
        execute if data storage vdc:inv 1.Inv[{Slot:9b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Inv[{Slot:9b}]
        execute if data storage vdc:inv 1.Inv[{Slot:9b}] run item replace entity @s inventory.0 from entity 0-0-0-0-3 contents
        execute if data storage vdc:inv 1.Inv[{Slot:9b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:10b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Inv[{Slot:10b}]
        execute if data storage vdc:inv 1.Inv[{Slot:10b}] run item replace entity @s inventory.1 from entity 0-0-0-0-3 contents
        execute if data storage vdc:inv 1.Inv[{Slot:10b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:11b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Inv[{Slot:11b}]
        execute if data storage vdc:inv 1.Inv[{Slot:11b}] run item replace entity @s inventory.2 from entity 0-0-0-0-3 contents
        execute if data storage vdc:inv 1.Inv[{Slot:11b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:12b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Inv[{Slot:12b}]
        execute if data storage vdc:inv 1.Inv[{Slot:12b}] run item replace entity @s inventory.3 from entity 0-0-0-0-3 contents
        execute if data storage vdc:inv 1.Inv[{Slot:12b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:13b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Inv[{Slot:13b}]
        execute if data storage vdc:inv 1.Inv[{Slot:13b}] run item replace entity @s inventory.4 from entity 0-0-0-0-3 contents
        execute if data storage vdc:inv 1.Inv[{Slot:13b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:14b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Inv[{Slot:14b}]
        execute if data storage vdc:inv 1.Inv[{Slot:14b}] run item replace entity @s inventory.5 from entity 0-0-0-0-3 contents
        execute if data storage vdc:inv 1.Inv[{Slot:14b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:15b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Inv[{Slot:15b}]
        execute if data storage vdc:inv 1.Inv[{Slot:15b}] run item replace entity @s inventory.6 from entity 0-0-0-0-3 contents
        execute if data storage vdc:inv 1.Inv[{Slot:15b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:16b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Inv[{Slot:16b}]
        execute if data storage vdc:inv 1.Inv[{Slot:16b}] run item replace entity @s inventory.7 from entity 0-0-0-0-3 contents
        execute if data storage vdc:inv 1.Inv[{Slot:16b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:17b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Inv[{Slot:17b}]
        execute if data storage vdc:inv 1.Inv[{Slot:17b}] run item replace entity @s inventory.8 from entity 0-0-0-0-3 contents
        execute if data storage vdc:inv 1.Inv[{Slot:17b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:18b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Inv[{Slot:18b}]
        execute if data storage vdc:inv 1.Inv[{Slot:18b}] run item replace entity @s inventory.9 from entity 0-0-0-0-3 contents
        execute if data storage vdc:inv 1.Inv[{Slot:18b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:19b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Inv[{Slot:19b}]
        execute if data storage vdc:inv 1.Inv[{Slot:19b}] run item replace entity @s inventory.10 from entity 0-0-0-0-3 contents
        execute if data storage vdc:inv 1.Inv[{Slot:19b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:20b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Inv[{Slot:20b}]
        execute if data storage vdc:inv 1.Inv[{Slot:20b}] run item replace entity @s inventory.11 from entity 0-0-0-0-3 contents
        execute if data storage vdc:inv 1.Inv[{Slot:20b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:21b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Inv[{Slot:21b}]
        execute if data storage vdc:inv 1.Inv[{Slot:21b}] run item replace entity @s inventory.12 from entity 0-0-0-0-3 contents
        execute if data storage vdc:inv 1.Inv[{Slot:21b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:22b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Inv[{Slot:22b}]
        execute if data storage vdc:inv 1.Inv[{Slot:22b}] run item replace entity @s inventory.13 from entity 0-0-0-0-3 contents
        execute if data storage vdc:inv 1.Inv[{Slot:22b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:23b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Inv[{Slot:23b}]
        execute if data storage vdc:inv 1.Inv[{Slot:23b}] run item replace entity @s inventory.14 from entity 0-0-0-0-3 contents
        execute if data storage vdc:inv 1.Inv[{Slot:23b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:24b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Inv[{Slot:24b}]
        execute if data storage vdc:inv 1.Inv[{Slot:24b}] run item replace entity @s inventory.15 from entity 0-0-0-0-3 contents
        execute if data storage vdc:inv 1.Inv[{Slot:24b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:25b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Inv[{Slot:25b}]
        execute if data storage vdc:inv 1.Inv[{Slot:25b}] run item replace entity @s inventory.16 from entity 0-0-0-0-3 contents
        execute if data storage vdc:inv 1.Inv[{Slot:25b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:26b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Inv[{Slot:26b}]
        execute if data storage vdc:inv 1.Inv[{Slot:26b}] run item replace entity @s inventory.17 from entity 0-0-0-0-3 contents
        execute if data storage vdc:inv 1.Inv[{Slot:26b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:27b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Inv[{Slot:27b}]
        execute if data storage vdc:inv 1.Inv[{Slot:27b}] run item replace entity @s inventory.18 from entity 0-0-0-0-3 contents
        execute if data storage vdc:inv 1.Inv[{Slot:27b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:28b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Inv[{Slot:28b}]
        execute if data storage vdc:inv 1.Inv[{Slot:28b}] run item replace entity @s inventory.19 from entity 0-0-0-0-3 contents
        execute if data storage vdc:inv 1.Inv[{Slot:28b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:29b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Inv[{Slot:29b}]
        execute if data storage vdc:inv 1.Inv[{Slot:29b}] run item replace entity @s inventory.20 from entity 0-0-0-0-3 contents
        execute if data storage vdc:inv 1.Inv[{Slot:29b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:30b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Inv[{Slot:30b}]
        execute if data storage vdc:inv 1.Inv[{Slot:30b}] run item replace entity @s inventory.21 from entity 0-0-0-0-3 contents
        execute if data storage vdc:inv 1.Inv[{Slot:30b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:31b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Inv[{Slot:31b}]
        execute if data storage vdc:inv 1.Inv[{Slot:31b}] run item replace entity @s inventory.22 from entity 0-0-0-0-3 contents
        execute if data storage vdc:inv 1.Inv[{Slot:31b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:32b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Inv[{Slot:32b}]
        execute if data storage vdc:inv 1.Inv[{Slot:32b}] run item replace entity @s inventory.23 from entity 0-0-0-0-3 contents
        execute if data storage vdc:inv 1.Inv[{Slot:32b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:33b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Inv[{Slot:33b}]
        execute if data storage vdc:inv 1.Inv[{Slot:33b}] run item replace entity @s inventory.24 from entity 0-0-0-0-3 contents
        execute if data storage vdc:inv 1.Inv[{Slot:33b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:34b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Inv[{Slot:34b}]
        execute if data storage vdc:inv 1.Inv[{Slot:34b}] run item replace entity @s inventory.25 from entity 0-0-0-0-3 contents
        execute if data storage vdc:inv 1.Inv[{Slot:34b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:35b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Inv[{Slot:35b}]
        execute if data storage vdc:inv 1.Inv[{Slot:35b}] run item replace entity @s inventory.26 from entity 0-0-0-0-3 contents

    #护甲
        #脚
        execute if data storage vdc:inv 1.Inv[{Slot:100b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:100b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Inv[{Slot:100b}]
        execute if data storage vdc:inv 1.Inv[{Slot:100b}] run item replace entity @s armor.feet from entity 0-0-0-0-3 contents
        #
        execute if data storage vdc:inv 1.Inv[{Slot:101b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:101b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Inv[{Slot:101b}]
        execute if data storage vdc:inv 1.Inv[{Slot:101b}] run item replace entity @s armor.legs from entity 0-0-0-0-3 contents
        #
        execute if data storage vdc:inv 1.Inv[{Slot:102b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:102b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Inv[{Slot:102b}]
        execute if data storage vdc:inv 1.Inv[{Slot:102b}] run item replace entity @s armor.chest from entity 0-0-0-0-3 contents
        #
        execute if data storage vdc:inv 1.Inv[{Slot:103b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:103b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 1.Inv[{Slot:103b}]
        execute if data storage vdc:inv 1.Inv[{Slot:103b}] run item replace entity @s armor.head from entity 0-0-0-0-3 contents

    #末影箱
        execute if data storage vdc:inv 1.Inv[{Slot:0b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:0b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Ender[{Slot:0b}]
        execute if data storage vdc:inv 1.Inv[{Slot:0b}] run item replace entity @s enderchest.0 from entity 0-0-0-0-3 contents
        execute if data storage vdc:inv 1.Inv[{Slot:1b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:1b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Ender[{Slot:1b}]
        execute if data storage vdc:inv 1.Inv[{Slot:1b}] run item replace entity @s enderchest.1 from entity 0-0-0-0-3 contents
        execute if data storage vdc:inv 1.Inv[{Slot:2b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:2b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Ender[{Slot:2b}]
        execute if data storage vdc:inv 1.Inv[{Slot:2b}] run item replace entity @s enderchest.2 from entity 0-0-0-0-3 contents
        execute if data storage vdc:inv 1.Inv[{Slot:3b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:3b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Ender[{Slot:3b}]
        execute if data storage vdc:inv 1.Inv[{Slot:3b}] run item replace entity @s enderchest.3 from entity 0-0-0-0-3 contents
        execute if data storage vdc:inv 1.Inv[{Slot:4b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:4b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Ender[{Slot:4b}]
        execute if data storage vdc:inv 1.Inv[{Slot:4b}] run item replace entity @s enderchest.4 from entity 0-0-0-0-3 contents
        execute if data storage vdc:inv 1.Inv[{Slot:5b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:5b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Ender[{Slot:5b}]
        execute if data storage vdc:inv 1.Inv[{Slot:5b}] run item replace entity @s enderchest.5 from entity 0-0-0-0-3 contents
        execute if data storage vdc:inv 1.Inv[{Slot:6b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:6b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Ender[{Slot:6b}]
        execute if data storage vdc:inv 1.Inv[{Slot:6b}] run item replace entity @s enderchest.6 from entity 0-0-0-0-3 contents
        execute if data storage vdc:inv 1.Inv[{Slot:7b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:7b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Ender[{Slot:7b}]
        execute if data storage vdc:inv 1.Inv[{Slot:7b}] run item replace entity @s enderchest.7 from entity 0-0-0-0-3 contents
        execute if data storage vdc:inv 1.Inv[{Slot:8b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:8b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Ender[{Slot:8b}]
        execute if data storage vdc:inv 1.Inv[{Slot:8b}] run item replace entity @s enderchest.8 from entity 0-0-0-0-3 contents
        execute if data storage vdc:inv 1.Inv[{Slot:10b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:10b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Ender[{Slot:10b}]
        execute if data storage vdc:inv 1.Inv[{Slot:10b}] run item replace entity @s enderchest.10 from entity 0-0-0-0-3 contents
        execute if data storage vdc:inv 1.Inv[{Slot:11b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:11b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Ender[{Slot:11b}]
        execute if data storage vdc:inv 1.Inv[{Slot:11b}] run item replace entity @s enderchest.11 from entity 0-0-0-0-3 contents
        execute if data storage vdc:inv 1.Inv[{Slot:12b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:12b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Ender[{Slot:12b}]
        execute if data storage vdc:inv 1.Inv[{Slot:12b}] run item replace entity @s enderchest.12 from entity 0-0-0-0-3 contents
        execute if data storage vdc:inv 1.Inv[{Slot:13b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:13b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Ender[{Slot:13b}]
        execute if data storage vdc:inv 1.Inv[{Slot:13b}] run item replace entity @s enderchest.13 from entity 0-0-0-0-3 contents
        execute if data storage vdc:inv 1.Inv[{Slot:14b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:14b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Ender[{Slot:14b}]
        execute if data storage vdc:inv 1.Inv[{Slot:14b}] run item replace entity @s enderchest.14 from entity 0-0-0-0-3 contents
        execute if data storage vdc:inv 1.Inv[{Slot:15b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:15b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Ender[{Slot:15b}]
        execute if data storage vdc:inv 1.Inv[{Slot:15b}] run item replace entity @s enderchest.15 from entity 0-0-0-0-3 contents
        execute if data storage vdc:inv 1.Inv[{Slot:16b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:16b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Ender[{Slot:16b}]
        execute if data storage vdc:inv 1.Inv[{Slot:16b}] run item replace entity @s enderchest.16 from entity 0-0-0-0-3 contents
        execute if data storage vdc:inv 1.Inv[{Slot:18b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:18b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Ender[{Slot:18b}]
        execute if data storage vdc:inv 1.Inv[{Slot:18b}] run item replace entity @s enderchest.18 from entity 0-0-0-0-3 contents
        execute if data storage vdc:inv 1.Inv[{Slot:19b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:19b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Ender[{Slot:19b}]
        execute if data storage vdc:inv 1.Inv[{Slot:19b}] run item replace entity @s enderchest.19 from entity 0-0-0-0-3 contents
        execute if data storage vdc:inv 1.Inv[{Slot:20b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:20b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Ender[{Slot:20b}]
        execute if data storage vdc:inv 1.Inv[{Slot:20b}] run item replace entity @s enderchest.20 from entity 0-0-0-0-3 contents
        execute if data storage vdc:inv 1.Inv[{Slot:21b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:21b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Ender[{Slot:21b}]
        execute if data storage vdc:inv 1.Inv[{Slot:21b}] run item replace entity @s enderchest.21 from entity 0-0-0-0-3 contents
        execute if data storage vdc:inv 1.Inv[{Slot:22b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:22b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Ender[{Slot:22b}]
        execute if data storage vdc:inv 1.Inv[{Slot:22b}] run item replace entity @s enderchest.22 from entity 0-0-0-0-3 contents
        execute if data storage vdc:inv 1.Inv[{Slot:23b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:23b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Ender[{Slot:23b}]
        execute if data storage vdc:inv 1.Inv[{Slot:23b}] run item replace entity @s enderchest.23 from entity 0-0-0-0-3 contents
        execute if data storage vdc:inv 1.Inv[{Slot:24b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:24b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Ender[{Slot:24b}]
        execute if data storage vdc:inv 1.Inv[{Slot:24b}] run item replace entity @s enderchest.24 from entity 0-0-0-0-3 contents
        execute if data storage vdc:inv 1.Inv[{Slot:25b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:25b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Ender[{Slot:25b}]
        execute if data storage vdc:inv 1.Inv[{Slot:25b}] run item replace entity @s enderchest.25 from entity 0-0-0-0-3 contents
        execute if data storage vdc:inv 1.Inv[{Slot:26b}] run data remove entity 0-0-0-0-3 item
        execute if data storage vdc:inv 1.Inv[{Slot:26b}] run data modify entity 0-0-0-0-3 item set from storage vdc:inv 0.Ender[{Slot:26b}]
        execute if data storage vdc:inv 1.Inv[{Slot:26b}] run item replace entity @s enderchest.26 from entity 0-0-0-0-3 contents
    scoreboard players set @s inv.operating 0