# inputs: @s, scb(@s, inv.part.root), sto(_,name)
# 切换到指定名称的物品栏
# 与 ../del_this 配合使用可以临时导入新的物品栏，并在之后移除。
## 保存
function _inv:save/all
## 处理数据
execute store result storage _ id int 1 run scoreboard players get @s inv.part.root
execute store result storage _ uid int 1 run scoreboard players get @s uid
function _inv:switch/m.to-id-name-force with storage _

## 加载
function _inv:load/all