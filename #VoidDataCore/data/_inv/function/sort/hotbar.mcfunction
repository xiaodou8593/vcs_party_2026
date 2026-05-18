data remove storage vdc:inv 1
data modify storage vdc:inv 1.Unsorted.Inv set from entity @s Inventory
data modify storage vdc:inv 1.Hotbar set value []

data modify storage vdc:inv 1.Hotbar append from storage vdc:inv 1.Unsorted.Inv[{Slot:0b}]
data modify storage vdc:inv 1.Hotbar append from storage vdc:inv 1.Unsorted.Inv[{Slot:1b}]
data modify storage vdc:inv 1.Hotbar append from storage vdc:inv 1.Unsorted.Inv[{Slot:2b}]
data modify storage vdc:inv 1.Hotbar append from storage vdc:inv 1.Unsorted.Inv[{Slot:3b}]
data modify storage vdc:inv 1.Hotbar append from storage vdc:inv 1.Unsorted.Inv[{Slot:4b}]
data modify storage vdc:inv 1.Hotbar append from storage vdc:inv 1.Unsorted.Inv[{Slot:5b}]
data modify storage vdc:inv 1.Hotbar append from storage vdc:inv 1.Unsorted.Inv[{Slot:6b}]
data modify storage vdc:inv 1.Hotbar append from storage vdc:inv 1.Unsorted.Inv[{Slot:7b}]
data modify storage vdc:inv 1.Hotbar append from storage vdc:inv 1.Unsorted.Inv[{Slot:8b}]
data modify storage vdc:inv 1.Hotbar append from storage vdc:inv 1.Unsorted.Inv[{Slot:9b}]
data modify storage vdc:inv 1.Hotbar append from storage vdc:inv 1.Unsorted.Inv[{Slot:-106b}]