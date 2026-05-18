data remove storage vdc:inv 1
data modify storage vdc:inv 1.Unsorted.Equip set from entity @s equipment
data modify storage vdc:inv 1.Equip set value [{Slot:0b},{Slot:1b},{Slot:2b},{Slot:3b},{Slot:4b}]

    data modify storage vdc:inv 1.Equip[0] merge from storage vdc:inv 1.Unsorted.Equip.feet
    data modify storage vdc:inv 1.Equip[1] merge from storage vdc:inv 1.Unsorted.Equip.legs
    data modify storage vdc:inv 1.Equip[2] merge from storage vdc:inv 1.Unsorted.Equip.chest
    data modify storage vdc:inv 1.Equip[3] merge from storage vdc:inv 1.Unsorted.Equip.head
    data modify storage vdc:inv 1.Equip[4] merge from storage vdc:inv 1.Unsorted.Equip.offhand