##录入信息
data modify storage _ _ set value {Inv:[],Ender:[],Equip:[{},{},{},{},{}],Craft:[{},{},{},{}],cursor:{}}
    data modify storage _ _.Inv set from entity @s Inventory
    data modify storage _ _.Ender set from entity @s EnderItems
    # 捏点（光标物品） | 光标无物品时会替换为空气 所以不用初始化
    item replace entity 0-0-0-0-3 contents from entity @s player.cursor
    data modify storage _ _.cursor set from entity 0-0-0-0-3 item
    # 合成栏
        #
        item replace entity 0-0-0-0-3 contents from entity @s player.crafting.0
        data modify storage _ _.Craft[0] set from entity 0-0-0-0-3 item
        #
        item replace entity 0-0-0-0-3 contents from entity @s player.crafting.1
        data modify storage _ _.Craft[1] set from entity 0-0-0-0-3 item
        #
        item replace entity 0-0-0-0-3 contents from entity @s player.crafting.2
        data modify storage _ _.Craft[2] set from entity 0-0-0-0-3 item
        #
        item replace entity 0-0-0-0-3 contents from entity @s player.crafting.3
        data modify storage _ _.Craft[3] set from entity 0-0-0-0-3 item
    # 时间戳
    execute store result storage _ _.time_stamp int 1 run time query gametime
    # 装备
    function _inv:sort/equip
    data modify storage _ _.Equip set from storage vdc:inv 1.Equip