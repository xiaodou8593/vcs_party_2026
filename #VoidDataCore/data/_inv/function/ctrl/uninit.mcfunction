##storage
    data remove storage vdc:inv 0
    data remove storage vdc:inv 1
##配置
    scoreboard players reset inv VMR
    scoreboard players reset inv VMVA
    scoreboard players reset inv VMVB
    scoreboard players reset inv VMVC
##记分板
    scoreboard objectives remove inv.part.root
    scoreboard objectives remove inv.part.backpack
    scoreboard objectives remove inv.part.hotbar
    scoreboard objectives remove inv.part.equip
    scoreboard objectives remove inv.part.ender