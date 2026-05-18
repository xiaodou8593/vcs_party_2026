$data remove storage vdc:pllib 0[{uid:$(uid)}].Inv[0]
$execute unless data storage vdc:pllib 0[{uid:$(uid)}].Inv[0] run data modify storage vdc:pllib 0[{uid:$(uid)}].Inv set from storage vdc:inv default
$data modify storage _ inventory set from storage vdc:pllib 0[{uid:$(uid)}].Inv[0]
execute store result score @s inv.part.backpack run data get storage _ inventory.active_score.bp
execute store result score @s inv.part.hotbar run data get storage _ inventory.active_score.hb
execute store result score @s inv.part.equip run data get storage _ inventory.active_score.eq
execute store result score @s inv.part.ender run data get storage _ inventory.active_score.ed
execute store result score @s inv.part.root run data get storage _ inventory.id