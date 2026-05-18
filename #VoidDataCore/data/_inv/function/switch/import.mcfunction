# inputs: @s, sto(_, import){ i:id, s:name ...}
# 从 sto(_, import) 中导入新表格
# 与 ../del_this 配合使用可以临时导入新的物品栏，并在之后移除。
## 保存
function _inv:save/all
## 处理数据
data modify storage _ inventory set from storage vdc:inv default[0]
data modify storage _ inventory merge from storage _ import
execute store result storage _ uid int 1 run scoreboard players get @s uid
data modify storage _ name set from storage _ inventory.name
function _inv:switch/x/import with storage _
## 加载
function _inv:load/all