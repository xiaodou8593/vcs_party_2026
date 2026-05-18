# inputs: @s
# 按默认格式更新表格
## 保存
function _inv:save/all
## 处理数据
#
data modify storage _ inventory set from storage vdc:inv default[0]
#
scoreboard players add @s inv.defcount 1
    execute store result storage _ inventory.id int 1 run scoreboard players get @s inv.defcount
    execute store result storage _ id int 1 run scoreboard players get @s inv.defcount
    execute store result storage _ uid int 1 run scoreboard players get @s uid
#
function _inv:switch/x/new with storage _
## 记分板
scoreboard players operation @s inv.part.root = @s inv.defcount
scoreboard players set @s inv.part.backpack 0
scoreboard players set @s inv.part.hotbar 0
scoreboard players set @s inv.part.equip 0
scoreboard players set @s inv.part.ender 0

## 加载
function _inv:load/all