$data modify storage vdc:pllib 0[{name:"$(name)"}].Inv set from storage vdc:inv default
##初始化分数
scoreboard players add @s inv.part.root 0
scoreboard players add @s inv.part.backpack 0
scoreboard players add @s inv.part.hotbar 0
scoreboard players add @s inv.part.equip 0
scoreboard players add @s inv.part.ender 0
scoreboard players add @s inv.combo 0