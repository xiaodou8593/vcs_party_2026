data remove storage vdc:inv 1
data modify storage vdc:inv 1.Ender set from entity @s EnderItems
data modify storage vdc:inv 1.Unsorted.Inv set from entity @s Inventory
data modify storage vdc:inv 1.Unsorted.Equip set from entity @s equipment
    function _inv:sort.op